# O-RU M-plane installation

Extract the release at `/opt/siderix-nr`. Install the jammy OS packages listed
in `mplane/stack.json`, including CMake >=3.19, then build once natively on the
board (A53/aarch64, PYNQ Ubuntu 22.04):

```sh
cd /opt/siderix-nr
mplane/build_stack.sh /opt/siderix-nr/mplane-stack
cp mplane/siderix-oru-mplane.service /etc/systemd/system/
systemctl daemon-reload
systemctl enable --now siderix-oru-mplane
```

The recipe downloads hash-pinned sources and Python artifacts, applies the
shipped stack patches, installs under the chosen prefix, and becomes a no-op
when its manifest/patch stamp is unchanged; a changed stamp rebuilds from an
empty prefix (the download cache stays).
The stack has been verified both on `x86_64` hosts (Python `3.12`) and natively on `aarch64` PYNQ RFSoC boards (ZCU208, ZCU216, RFSoC 4x2), passing all 28/28 O-RAN WG4 M-plane conformance tests across 20, 40, and 100 MHz.

The unit runs the app with the release's immutable deployment, carrier and
calibration (`ru_calibration.json`: array facts and PTP latency for deployment
`fronthaul_fec`, each with its `source`; hardware PTP refuses null or provisional
latency). The selected FEC mode must be in HWH-derived `network.fec_modes`
and match the installed peer; it is not exposed over NETCONF.
`/var/lib/siderix-oru` holds sysrepo's reset-persistent startup datastore, SSH
host key, ptp4l/daemon logs and generated activation file. The app loads
clocks/overlay and the optical network, restores startup and refreshes system-created identity,
starts hardware-timestamped ptp4l and serves capabilities. The sync authority
arms radio time only after acceptable PHC lock. Runtime radio configuration is empty on a fresh repository until
a NETCONF client writes it. There is no initialization helper or `/run` copy.

Netopeer2 owns NETCONF SSH port 830; the platform sshd (administration) is
separate. Deployment format v4 configures `mplane.ssh_port`,
`mplane.call_home` (address and optional port, default 4334),
`mplane.retry_interval` (seconds), and `mplane.default_account`. The packaged
default account is `oranuser`, password **`o-ran-password`**, stored as a SHA-512
crypt hash. Set the account/hash and controller addresses in the deployment
before packaging the release. SSH clients authenticate with that
password on a fresh datastore. Accounts thereafter live in `o-ran-usermgmt`
running, persisted in startup; deployment changes do not overwrite them.
Keep the deployment's default account name stable for that datastore's lifetime.
Provision another enabled PASSWORD account and add its name to the `sudo` NACM
group before closing the default account's creating session. The default then
becomes disabled across restarts. Factory-reset re-enablement is not implemented.
Names use lowercase letters/digits (3–32 characters, starting with a letter);
passwords use the YANG type's allowed characters and 8–128-character length.
Enabled accounts require a password. `chg-password` changes the session user's
own password after verifying the current password and new confirmation.
Certificate/public-key authentication is not implemented.

NACM is enabled before SSH starts. Its generated policy follows MP v22 Table
6.5-1 for sudo, nms, fm-pm, swm, smo, and hybrid-odu; no carrier group or sro-id
is advertised. Passwords are never readable. Group membership is configurable;
policy/default-access controls are protected from all NETCONF clients. Unlisted
modules are denied, with explicit basic NETCONF datastore/subscription RPC
grants. The stack's `root` recovery identity is reserved from remote accounts,
and no local NETCONF recovery listener is created. The app derives enabled
accounts' SSH hashed-password entries atomically; do not maintain another user
list in server configuration. Stored SHA-512 crypt hashes encode `/` as `_` to
fit O-RAN's password type; that format also supports hash import/datastore copy.

The client configures processing elements, endpoints, carriers, links, VLANs,
optional L2 MTU and transport delay in running, then requests ACTIVE. The
controller writes activation and starts the daemon on the synchronized platform,
reporting BUSY then READY. SLEEP retains READY and withdraws grants; carrier
admission changes use SIGHUP. The software datapath stops when no carrier is
ACTIVE or SLEEP; hardware stops and mutes when no carrier is ACTIVE. Carrier
changes never reload the platform. Restarts require
client activation; datapath failures autonomously set INACTIVE/DISABLED/FAILED.
Configuration linked to an ACTIVE carrier is frozen except for `active`.
System-created identity and unimplemented operator fields are protected.
`oran_config.py` performs this client sequence for OCUDU. Native per-session
supervision and software-only reset preserve the started platform and S-plane;
reset deactivates carriers and restarts management without FPGA, clock, converter,
OS or board reinitialization. FM, atomic A/B software management (`o-ran-software-management` over SFTP with SHA-256 verification), and generated file/trace diagnostics are served; DHCP, TLS, and factory reset are absent. G.8275.1 configuration,
sync status and notifications use `o-ran-sync`; FREERUN deactivates carriers and
blocks activation until LOCKED/HOLDOVER. Recovery requires client activation.
Holdover defaults to disabled (`--holdover-seconds 0`); board qualification is
required before selecting a nonzero duration. LMK external-reference loss while
in holdover is not detected by the existing clock readbacks.

The model set is MP-YANGs R005 v22 (`yang/NOTICE`); the YANG authority,
capability rules and the CONF v17 emulator cases are described in
`docs/e2e-orin-5gc.md` and `sw/ru/README.md`.

Fault management serves the unchanged `o-ran-fm` model. Alarm 17 follows the
existing PTP lock state (including source loss during holdover); alarm 18 follows
FREERUN and the existing carrier deactivation. Vendor alarm 1000 reports each
carrier affected by a detected datapath failure. Read `active-alarm-list` after
subscribing; notifications report changes, without replaying existing alarms.
The unprivileged `fm_netconf_loopback` test uses the real NETCONF stack and
loopback radio with a doubled external PTP/PHC process boundary. Namespace tests
use the real emulator PTP server and remain subject to host namespace policy.

File management offers only generated, typed diagnostics under logical
`o-ran/log/`, with bounded history/retention. Raw daemon/server logs,
configuration, credentials and addresses are excluded. SFTP requires the
request's explicit host-key pins and transient password; FTPES is unimplemented.
The vendor incoming folder is inert, bounded and never exported or executed.
See the management-plane document for limits and namespace test commands.
