#!/usr/bin/env python3
# SPDX-License-Identifier: GPL-3.0-or-later
# Copyright (c) 2026 SORU Contributors @ UCSD
"""Verify/deploy an O-RU release and run its M-plane app and optional OCUDU peer.

The app owns radio activation. The OCUDU client edits running over NETCONF
before starting the DU. Software runs use the same veth link as the interop bench.
"""
import argparse
from contextlib import contextmanager
import json
from pathlib import Path, PurePosixPath
import shlex
import subprocess
import sys
import tarfile
from tempfile import TemporaryDirectory

HERE = Path(__file__).resolve().parent
EXAMPLE = HERE.parent
ROOT = EXAMPLE.parent
sys.path[:0] = [str(HERE), str(EXAMPLE / "tools")]
import oru_board  # noqa: E402  The one release verifier and the one board bring-up.

def quote(path):
    return shlex.quote(str(path))


class Target:
    """Where the O-RU runs: the board over SSH, or this host standing in for it.

    One command runner, so the host bench and the board deployment take the
    same path. `release` holds the extracted release; `work` holds what this
    coordinator generates and what the run writes.
    """

    def __init__(self, directory, ssh=None):
        self.release = PurePosixPath(directory) / "release"
        self.work = PurePosixPath(directory) / "work"
        self.state = PurePosixPath(directory) / "state"
        self.stack = PurePosixPath(directory) / "mplane-stack"
        self.ssh = ssh
        assert self.release.is_absolute(), "the target directory must be absolute"

    def argv(self, command):
        command = [str(word) for word in command]
        return ["ssh", self.ssh, shlex.join(command)] if self.ssh else command

    def run(self, command, **kwargs):
        return subprocess.run(self.argv(command), check=True, **kwargs)

    def sh(self, script, **kwargs):
        return self.run(["sh", "-c", script], **kwargs)

    def put(self, path, mode="644"):
        """Copy one local file into the work directory over the command channel."""
        remote = quote(self.work / Path(path).name)
        with open(path, "rb") as stream:
            self.sh(f"mkdir -p {quote(self.work)} && cat > {remote} && chmod {mode} {remote}", stdin=stream)

    def install(self, tarball):
        """Extract the verified release over one stream; an older one leaves
        nothing. `tar` rejects a truncated transfer and `oru_board.py` checks
        every file again on the board, so nothing re-hashes it here."""
        assert Path(tarball).is_file(), "a deployment pushes the release archive"
        with open(tarball, "rb") as stream:
            self.sh(f"rm -rf {quote(self.release)} {quote(self.work)} && "
                    f"mkdir -p {quote(self.release)} {quote(self.work)} && "
                    f"tar xzf - -C {quote(self.release)} --strip-components=1", stdin=stream)
        self.run([self.release / "mplane/build_stack.sh", self.stack])
        self.run(["ln", "-s", self.stack, self.release / "mplane-stack"])

    def namespace(self):
        """The `unshare` form this target needs. A user namespace holds no
        capability over `/dev/mem`, so a root target must not take one; an
        unprivileged host bench has no other way to create the link."""
        uid = self.run(["id", "-u"], capture_output=True, text=True).stdout.strip()
        return ["unshare", "--net"] if uid == "0" else ["unshare", "--user", "--map-root-user", "--net"]


@contextmanager
def verified(release):
    """A release directory on this server that has passed its own manifest."""
    release = Path(release)
    if release.is_dir():
        yield release, oru_board.verify(release)
        return
    with TemporaryDirectory() as unpacked:
        with tarfile.open(release) as archive:
            archive.extractall(unpacked, filter="data")
        root, = Path(unpacked).iterdir()
        yield root, oru_board.verify(root)


def install_du_config(gnb_source, work, target):
    """Install client input; the running O-RU validates its configuration."""
    source = work / "gnb-source.yml"
    source.write_bytes(Path(gnb_source).read_bytes())
    target.put(source)
    target.put(HERE / "fronthaul_link.sh", mode="755")


SERVE = r'''set -eu
work=$1 release=$2 ru_if=$3 seconds=$4 du=$5 mode=$6 state=$7
shift 7
cd "$work"
rm -f ready
: > ru.log
: > du.log
if [ "$mode" = software ]; then
  ip link set lo up
  unshare --net sh -c 'touch ready
    ip link set lo up
    until ip link show "$1" > /dev/null 2>&1; do sleep 0.05; done
    ip link set "$1" up
    shift
    exec "$@"' sh "$ru_if" "$@" >> ru.log 2>&1 &
  app=$!
  until [ -e ready ]; do sleep 0.05; done
  export ORU_PYTHON="$release/mplane-stack/venv/bin/python"
  "$work/fronthaul_link.sh" "$work/gnb-source.yml" "$work/ru_deployment.json" "$app"
  host=192.0.2.1
else
  "$@" >> ru.log 2>&1 &
  app=$!
  host=127.0.0.1
fi
trap 'kill "$app" 2>/dev/null || true; wait "$app" || true' EXIT INT TERM
"$release/mplane-stack/venv/bin/python" "$release/oran_config.py" "$work/gnb-source.yml" \
  --ofh-test-out "$work/gnb.yml" --ru-host "$host" --ru-user oranuser --ru-password o-ran-password
# Display metrics only; all runtime configuration went through NETCONF.
"$release/mplane-stack/venv/bin/python" - "$work/gnb.yml" <<'PY'
import sys, yaml
path=sys.argv[1]
data=yaml.safe_load(open(path))
data['metrics']={'autostart_stdout_metrics': True}
with open(path,'w') as output: yaml.safe_dump(data,output,sort_keys=False)
PY
timeout --signal=INT "$seconds" "$du" -c "$work/gnb.yml" >> du.log 2>&1 &
du_pid=$!
tail -n +1 -f --pid="$du_pid" "$state/daemon.log" | sed -u 's/^/ru | /' &
tail -n +1 -f --pid="$du_pid" du.log | sed -u 's/^/du | /' &
status=0; wait "$du_pid" || status=$?
[ "$status" = 0 ] || [ "$status" = 124 ]
kill "$app"
wait "$app"
trap - EXIT INT TERM
cat "$state/daemon.log"
'''


def ru_command(target, arguments):
    command = [target.release / "mplane-stack/venv/bin/python", target.release / "mplane/ru_mplane.py", "serve",
        "--config", target.release / "carrier.json", "--deployment",
        target.work / "ru_deployment.json" if arguments.datapath == "software" else target.release / "ru_deployment.json",
        "--state", target.state]
    if getattr(arguments, "daemon", None):
        command += ["--daemon", arguments.daemon]
    return command


def serve(target, arguments):
    external = arguments.peer == "external"
    with verified(arguments.release) as (release, _), TemporaryDirectory() as work:
        deployment = json.loads((release / "ru_deployment.json").read_text())
        if external:
            assert arguments.datapath == "hardware" and arguments.du is None
        else:
            assert arguments.du, "--du is required for the ocudu peer"
            install_du_config(arguments.gnb_config, Path(work), target)
        if arguments.datapath == "software":
            deployment["datapath"] = "software"
            copy = Path(work) / "ru_deployment.json"
            copy.write_text(json.dumps(deployment))
            target.put(copy)
    seconds = arguments.seconds if arguments.seconds is not None else (0 if external else 15)
    assert seconds >= 0 and (external or seconds > 0)
    if external:
        command = ru_command(target, arguments)
        if seconds:
            command = ["timeout", "--signal=INT", seconds, *command]
    else:
        command = (target.namespace() if arguments.datapath == "software" else []) + [
            "sh", "-s", "--", target.work, target.release, deployment["network_interface"], seconds,
            arguments.du, arguments.datapath, target.state, *ru_command(target, arguments)]
    process = subprocess.Popen(target.argv(command), stdin=subprocess.DEVNULL if external else subprocess.PIPE,
                               stdout=subprocess.PIPE, stderr=subprocess.STDOUT, text=True)
    if not external:
        process.stdin.write(SERVE)
        process.stdin.close()
    for line in process.stdout:
        print(line.rstrip("\n"), flush=True)
    assert process.wait() in ((0, 124) if external and seconds else (0,)), "the app did not stop cleanly"
    return "M-plane app stopped"


def dashboard(rest):
    """The retained finite-burst diagnostic: `ota_board.py` nodes measure grid
    EVM and CFO for the `nr_radio_test` overlay, which the O-RU release does not
    replace. It keeps the shared node transport and browser view; this program
    is only its entry point, so the server still runs one coordinator."""
    sys.path.insert(0, str(Path(__file__).resolve().parent / "host_radio"))
    import protocol
    import radio_dashboard

    class Coordinator(radio_dashboard.Coordinator):
        def __init__(self, token):
            super().__init__(token, protocol, lambda *args, **kwargs: radio_dashboard.request(
                *args, **kwargs, port=protocol.NODE_PORT, subnet=protocol.SUBNET))

    sys.argv[1:] = rest
    radio_dashboard.main(Coordinator, protocol)


def main(argv=None):
    parser = argparse.ArgumentParser(description=__doc__,
                                     formatter_class=argparse.RawDescriptionHelpFormatter)
    parser.add_argument("--release", type=Path, help="the packaged O-RU release archive",
                        default=EXAMPLE / "build/release/zcu208-nr-oru.tar.gz")
    parser.add_argument("--ssh", help="the board on the management subnet, for example root@192.168.50.20")
    parser.add_argument("--directory", default="/opt/siderix-oru", help="persistent target directory for release, native stack and datastore")
    commands = parser.add_subparsers(dest="command", required=True)
    commands.add_parser("verify", help="check the release against its own release.json")
    commands.add_parser("deploy", help="verify the release here, then extract it on the target")
    board = commands.add_parser("bringup", help="run the board's own bring-up, with no DU attached")
    board.set_defaults(datapath="hardware")
    run = commands.add_parser("run", help="deploy, then serve")
    session = commands.add_parser("serve", help="bring the DU and the RU up in the primary topology")
    for command in (run, session):
        command.add_argument("--peer", choices=("ocudu", "external"), default="ocudu")
        command.add_argument("--du", help="the OCUDU gNB binary on the target; required for --peer ocudu")
        command.add_argument("--datapath", choices=("software", "hardware"), default="hardware")
        command.add_argument("--daemon", help="the RU daemon for a software datapath; "
                                              "the release's own is aarch64, so a host stand-in names its build")
        command.add_argument("--gnb-config", type=Path, default=EXAMPLE / "configs/gnb_20mhz.yml",
                             help="gNB source; oran_config reads the RU capability over NETCONF")
        command.add_argument("--seconds", type=int,
                             help="run duration; default 15 for ocudu, 0 (continuous) for external")
    commands.add_parser("dashboard", help="the finite-burst diagnostic view; --bind/--port go on to it")
    # `dashboard` forwards its own options, so they reach this parser unknown.
    arguments, rest = parser.parse_known_args(argv)
    if arguments.command == "dashboard":
        return dashboard(rest)
    assert not rest, f"unrecognized arguments: {' '.join(rest)}"
    target = Target(arguments.directory, arguments.ssh)
    if arguments.command == "verify":
        with verified(arguments.release) as (release, manifest):
            print(f"{release.name}: {len(manifest['sha256'])} files verified, "
                  f"routed setup slack {manifest['verification']['setup_slack_ns']} ns")
        return 0
    if arguments.command in ("deploy", "run"):
        with verified(arguments.release):
            target.install(arguments.release)
    if arguments.command == "bringup":
        target.run(ru_command(target, arguments))
    elif arguments.command in ("serve", "run"):
        serve(target, arguments)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
