#!/usr/bin/env python3
# SPDX-License-Identifier: GPL-3.0-or-later
# Copyright (c) 2026 SORU Contributors @ UCSD
"""Off-board checks of the O-RU coordinator: the release gate it applies before
it touches a board, the management-plane seam, and where each command runs.
No board, no SSH and no namespace. Run standalone or under pytest.
"""
import shutil
import sys
from pathlib import Path
from tempfile import TemporaryDirectory
from types import SimpleNamespace
from unittest.mock import MagicMock, patch

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
import coordinator  # noqa: E402
from test_oru_board import stand_in_release  # noqa: E402  The one stand-in release.

CAPABILITY = HERE.parent / "configs/gnb_20mhz.yml"


def test_a_changed_release_never_reaches_a_target():
    with TemporaryDirectory() as directory:
        release = stand_in_release(directory)
        with coordinator.verified(release) as (path, manifest):
            runtime_artifacts = [p for p in release.rglob("*") if p.is_file() and p != release / "release.json"]
            assert path == release and len(manifest["sha256"]) == len(runtime_artifacts)
        (release / "carrier.json").write_bytes(b"{}")
        try:
            with coordinator.verified(release):
                raise AssertionError("a changed release was accepted")
        except AssertionError as error:
            assert "carrier.json" in str(error), error


def test_du_input_is_installed_for_the_netconf_client():
    with TemporaryDirectory() as directory:
        work = Path(directory) / "work"
        work.mkdir()
        release = stand_in_release(directory)
        target = SimpleNamespace(work=work, put=MagicMock())
        coordinator.install_du_config(CAPABILITY, work, target)
        assert (work / "gnb-source.yml").read_bytes() == CAPABILITY.read_bytes()
        assert target.put.call_args_list[0].args == (work / "gnb-source.yml",)
        assert "oran_config.py" in coordinator.SERVE and "--ru-host" in coordinator.SERVE


def test_one_command_runner_reaches_the_board_and_this_host():
    board = coordinator.Target("/opt/siderix-oru", "root@192.168.50.20")
    host = coordinator.Target("/opt/siderix-oru")
    assert board.argv(["id", "-u"]) == ["ssh", "root@192.168.50.20", "id -u"]
    assert host.argv(["id", "-u"]) == ["id", "-u"]
    # The M-plane app runs on both datapaths; the software one reads the work copy
    # of the deployment that selects it.
    hardware = coordinator.ru_command(board, SimpleNamespace(
        datapath="hardware"))
    assert hardware[:3] == [board.release / "mplane-stack/venv/bin/python", board.release / "mplane/ru_mplane.py", "serve"]
    assert hardware[hardware.index("--state") + 1] == board.state
    assert hardware[hardware.index("--deployment") + 1] == board.release / "ru_deployment.json"
    software = coordinator.ru_command(board, SimpleNamespace(datapath="software", daemon=None))
    assert software[0] == board.release / "mplane-stack/venv/bin/python"
    assert software[software.index("--deployment") + 1] == board.work / "ru_deployment.json"


def test_redeploy_preserves_the_native_stack_and_datastore():
    with TemporaryDirectory() as directory:
        archive = Path(directory) / "release.tar.gz"
        archive.touch()
        target = coordinator.Target(directory)
        with patch.object(target, "sh") as extract, patch.object(target, "run") as run:
            target.install(archive)
        script = extract.call_args.args[0]
        assert str(target.state) not in script and str(target.stack) not in script
        assert run.call_args_list[0].args[0] == [target.release / "mplane/build_stack.sh", target.stack]
        assert run.call_args_list[1].args[0] == ["ln", "-s", target.stack, target.release / "mplane-stack"]


def test_external_peer_runs_continuously_on_the_physical_datapath():
    with TemporaryDirectory() as directory:
        release = stand_in_release(directory)
        target = coordinator.Target(directory)
        target.namespace = MagicMock(side_effect=AssertionError("external peer cannot use a veth namespace"))
        args = SimpleNamespace(release=release, peer="external", datapath="hardware", du=None,
                               seconds=None)
        child = MagicMock()
        child.stdout = ["ru_stats uplane_dl=1024 ul_uplane_sent=512\n"]
        child.wait.return_value = 0
        with patch("coordinator.install_du_config", side_effect=AssertionError("external peer owns DU settings")), \
                patch("coordinator.subprocess.Popen", return_value=child) as start:
            assert coordinator.serve(target, args) == "M-plane app stopped"
        command = start.call_args.args[0]
        assert command == [str(word) for word in coordinator.ru_command(target, args)]
        assert start.call_args.kwargs["stdin"] == coordinator.subprocess.DEVNULL
        target.namespace.assert_not_called()


def main():
    assert shutil.which("python3"), "the coordinator generates through tools/oran_config.py"
    tests = [v for k, v in sorted(globals().items()) if k.startswith("test_")]
    for test in tests:
        test()
        print(f"ok {test.__name__}")
    print(f"OK: {len(tests)} O-RU coordinator checks")


if __name__ == "__main__":
    main()
