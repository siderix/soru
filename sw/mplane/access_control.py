# SPDX-License-Identifier: GPL-3.0-or-later
# Copyright (c) 2026 SORU Contributors @ UCSD
"""MP v22 access policy and the account-to-SSH projection."""
import crypt
import hmac
import re
import threading
import time

import sysrepo

USERS = "/o-ran-usermgmt:users"
NACM = "/ietf-netconf-acm:nacm"
AUTH = "/ietf-netconf-server:netconf-server/listen/endpoints/endpoint[name='ssh']/ssh/ssh-server-parameters/client-authentication/users"
GROUPS = ("sudo", "nms", "fm-pm", "swm", "smo", "hybrid-odu")
CARRIER = "carrier"

# MP v22 Table 6.5-1, in column order GROUPS + carrier. Install the carrier
# column only while SHARED-ORU-MULTI-OPERATOR is announced.
PRIVILEGES = {
    "o-ran-supervision":             "RWX --- --- --- RW- RWX R-X",
    "o-ran-hardware":                "RWX RW- --- --- RWX R-- R--",
    "ietf-hardware":                 "RWX RWX R-X --- RWX R-X R-X",
    "o-ran-usermgmt":                "RWX --X --X --X RWX RWX --X",
    "o-ran-fm":                      "R-X R-X R-X --- R-X R-X R-X",
    "o-ran-fan":                     "R-- R-- R-- --- R-- R-- R--",
    "o-ran-sync":                    "RWX RWX R-- --- RWX R-X R-X",
    "o-ran-delay-management":        "RW- R-- R-- --- R-- RW- R--",
    "o-ran-module-cap":              "RW- R-- R-- --- R-- RW- R--",
    "o-ran-udp-echo":                "RW- R-- --- --- R-- R-- R--",
    "o-ran-operations":              "RWX RW- R-- --- RWX RWX R-X",
    "o-ran-uplane-conf":             "RWX RWX R-- --- R-- RWX RWX",
    "o-ran-beamforming":             "R-X R-X R-- --- R-- R-X R--",
    "o-ran-lbm":                     "RW- RW- R-- --- RW- R-- R--",
    "o-ran-software-management":     "R-X R-X R-- R-X R-X R-- R--",
    "o-ran-file-management":         "RWX RWX R-X --- RWX --- ---",
    "o-ran-ecpri-delay":             "RW- R-- R-- --- R-- RW- R--",
    "o-ran-performance-management":  "RWX RWX RWX --- RWX R-X R-X",
    "o-ran-transceiver":             "RW- RW- R-- --- RW- R-- R--",
    "o-ran-externalio":              "RWX RWX --- --- RWX R-- R--",
    "o-ran-ald-port":                "RWX RWX --- --- RWX RWX ---",
    "o-ran-interfaces":              "RWX RWX R-- --- RWX R-- R--",
    "ietf-ip":                       "RW- RW- R-- --- RW- R-- R--",
    "ietf-interfaces":               "RW- RW- R-- --- RW- R-- R--",
    "o-ran-processing-element":      "RW- RW- R-- --- RW- RW- R--",
    "o-ran-mplane-int":              "RW- RW- R-- --- RW- R-- R--",
    "o-ran-dhcp":                    "R-- R-- R-- --- R-- R-- R--",
    "o-ran-ald":                     "--X --- --- --- --X --X ---",
    "o-ran-troubleshooting":         "R-X R-X R-X --- R-X --- ---",
    "o-ran-trace":                   "R-X R-X R-X --- R-X --- ---",
    "o-ran-laa":                     "RW- RW- --- --- R-- RW- R--",
    "o-ran-laa-operations":          "R-X --- --- --- --- R-X ---",
    "o-ran-antenna-calibration":      "RWX R-- --- --- R-- RWX R-X",
    "ietf-netconf-acm":              "RW- R-- R-- R-- RW- RW- R--",
    "ietf-yang-library":             "R-X R-X R-X R-X R-X R-X R-X",
    "ietf-netconf-monitoring":       "R-X R-X R-X R-X R-X R-X R-X",
    "ietf-netconf-notifications":    "R-X R-X R-X R-X R-X R-X R-X",
    "o-ran-shared-cell":             "RW- RW- --- --- R-- RW- R--",
    "o-ran-ethernet-forwarding":     "RW- RW- --- --- RW- R-- R--",
    "ietf-subscribed-notifications": "RWX --- --- --- RWX --- ---",
    "o-ran-ves-subscribed-notifications": "RW- --- --- --- RW- --- ---",
    "ieee802-dot1x":                 "RW- RW- R-- --- RW- R-- R--",
    "ieee802-dot1x-eapol":           "RW- RW- R-- --- RW- R-- R--",
    "ieee802-dot1q-cfm":             "RW- RW- R-- --- RW- R-- R--",
    "o-ran-ieee802-dot1q-cfm":        "RW- RW- R-- --- RW- R-- R--",
    "ietf-system":                   "RW- RW- R-- --- RW- R-- R--",
    "ietf-truststore":               "RW- R-- --- --- RW- R-- R--",
    "ietf-keystore":                 "R-X R-X --- --- R-X R-X R--",
    "o-ran-certificates":            "RW- --- --- --- RW- RW- ---",
    "o-ran-frequency-band-measurement": "R-X R-- --- --- R-X R-X ---",
    "o-ran-pim":                     "RW- RW- --- --- RW- RW- RW-",
}
NOTIFICATION_ONLY = {
    (CARRIER, "o-ran-operations"): ("emergency-wake-up-complete", "deep-hibernate-activated"),
}


def groups(multi_operator=False):
    return GROUPS + (CARRIER,) if multi_operator else GROUPS


def policy(modules, multi_operator=False):
    def rule(name, module, operations, action="permit", **target):
        return dict(name=name, **{"module-name": module, "access-operations": operations,
                                 "action": action}, **target)
    # First-match NACM: immutable policy precedes every group permit. Membership
    # remains writable; denying only rule-list would allow disabling NACM itself.
    protected = [rule("password-hidden", "o-ran-usermgmt", "read", "deny",
                      path=USERS + "/user/password")]
    protected += [rule("fixed-" + leaf, "ietf-netconf-acm", "create update delete", "deny",
                       path=NACM + "/" + leaf) for leaf in
                  ("rule-list", "enable-nacm", "read-default", "write-default", "exec-default", "enable-external-groups")]
    # Table notes 5: all groups. Notes 3 and 11 explain the table's grants;
    # carrier follows notes 7, 8 and 10 (and single-carrier sro-id ownership check). Note 9 is void.
    protected += [rule("system-" + leaf, "ietf-system", operations, "deny", path="/ietf-system:" + path)
                  for leaf, path, operations in (("clock", "system/clock", "create update delete"),
                      ("authentication", "system/authentication", "create update delete"),
                      ("state", "system-state", "read")) if "ietf-system" in modules]
    lists = [{"name": "mp-protected", "group": ["*"], "rule": protected}]
    # MP 6.5 unions group privileges: full writers precede the restricted
    # NMS/SMO grants, so another group's permission can satisfy the request.
    columns = groups(True)
    accepted = groups(multi_operator)
    for group in ("sudo", "hybrid-odu", "smo", "nms", "fm-pm", "swm", CARRIER):
        if group not in accepted:
            continue
        column = columns.index(group)
        rules = []
        # Table notes 2 and 4 must precede this group's module permits.
        for role, module, path in (("nms", "o-ran-mplane-int", "mplane-info/configured-client-info"),
                                   ("smo", "o-ran-supervision", "supervision/cu-plane-monitoring")):
            if group == role and module in modules:
                rules.append(rule("restricted-container", module, "create update delete", "deny",
                                  path="/" + module + ":" + path))
        for module, row in PRIVILEGES.items():
            privileges = row.split()[column]
            own_password = module == "o-ran-usermgmt" and privileges == "--X"
            notifications = NOTIFICATION_ONLY.get((group, module))
            execute = "X" in privileges and notifications is None
            # RFC 8341 checks notifications with READ; MP 6.5 / 9.1.7 uses X.
            # Emit a notification-specific decision before any general read.
            if notifications:
                rules.extend(rule(module + "-" + name, module, "read", **{"notification-name": name})
                             for name in notifications)
            elif execute and not own_password:
                rules.append(rule(module + "-notifications", module, "read", **{"notification-name": "*"}))
            operations = []
            if "R" in privileges:
                operations.append("read")
            if "W" in privileges:
                operations.extend(("create", "update", "delete"))
            if execute and not own_password:
                operations.append("exec")  # Data-path rules cover actions, e.g. keystore generate-csr.
            if operations:
                rules.append(rule(module + "-data", module, " ".join(operations), path="/"))
            if execute:
                # Table note 8 limits these groups to changing their own password.
                rpc = "chg-password" if own_password else "*"
                rules.append(rule(module + "-rpc", module, "exec", **{"rpc-name": rpc}))
        # Basic NETCONF transport/datastore operations are outside Table 6.5-1.
        # Their data accesses still undergo NACM. No internal module grants.
        for rpc in ("edit-config", "copy-config", "delete-config", "lock", "unlock", "commit",
                    "discard-changes", "cancel-commit", "validate"):
            rules.append(rule("netconf-" + rpc, "ietf-netconf", "exec", **{"rpc-name": rpc}))
        rules.append(rule("subscribe", "notifications", "exec", **{"rpc-name": "create-subscription"}))
        lists.append({"name": "mp-" + group, "group": [group], "rule": rules})
    return {"enable-nacm": True, "read-default": "deny", "write-default": "deny",
            "exec-default": "deny", "enable-external-groups": False, "rule-list": lists}


def password_hash(password):
    # The unchanged O-RAN password-type excludes '/'. Store SHA-512 crypt with
    # '/' encoded as '_', then decode for libnetconf2's crypt_r authentication.
    return crypt.crypt(password, crypt.mksalt(crypt.METHOD_SHA512)).replace("/", "_")


def ssh_users(users):
    return [{"name": user["name"], "password": {"hashed-password": user["password"].replace("_", "/")}}
            for user in users if user.get("enabled")]


def valid_account_name(name):
    return re.fullmatch(r"[A-Za-z][A-Za-z0-9]{2,31}", name) is not None and name.lower() != "root"


def check_carrier_sro_ownership(username, user_groups, user_sro_ids, plane):
    """Enforce per-sro-id ownership when a carrier-only operator edits uplane-conf.

    Host/privileged roles (sudo, hybrid-odu, smo, nms) manage shared resources
    unrestricted. A carrier-only user may only configure carriers or links whose
    sro-id is absent or belongs to that user's configured sro-id list.
    """
    privileged = {"sudo", "hybrid-odu", "smo", "nms"}
    if CARRIER not in user_groups or (user_groups & privileged):
        return None
    allowed = set(user_sro_ids or ())
    for key in ("tx-array-carriers", "rx-array-carriers", "low-level-tx-links", "low-level-rx-links"):
        for item in plane.get(key, []):
            sro_id = item.get("sro-id")
            if sro_id is not None and sro_id not in allowed:
                return f"{key}[name='{item.get('name', '?')}'] sro-id '{sro_id}' is not owned by carrier user '{username}'"
    return None


class Accounts:
    def __init__(self, app, default, multi_operator=False):
        assert valid_account_name(default["name"])
        self.app, self.default = app, default["name"]
        self.multi_operator, self.groups = bool(multi_operator), groups(multi_operator)
        self.creating, self.pending, self.closed = {}, set(), set()
        self.retry_after = 0.0
        self.lock = threading.Lock()

    def initialize(self, session):
        existing = session.get_data(NACM).get("nacm", {}).get("groups", {})
        if "group" in existing:
            existing["group"] = [g for g in existing["group"] if g["name"] in self.groups]
        with session.get_ly_ctx() as ctx:
            modules = {module.name() for module in ctx if module.implemented()}
        session.replace_config({"nacm": {**policy(modules, self.multi_operator), "groups": existing}},
                               "ietf-netconf-acm", strict=True)
        # A restart closes every previous NETCONF session, including the creator.
        self.disable_default(session)

    def members(self, session, group):
        nacm_groups = session.get_data(NACM + "/groups").get("nacm", {}).get("groups", {}).get("group", [])
        return next((set(g.get("user-name", [])) for g in nacm_groups if g["name"] == group), set())

    def user_groups(self, session, username):
        nacm_groups = session.get_data(NACM + "/groups").get("nacm", {}).get("groups", {}).get("group", [])
        return {g["name"] for g in nacm_groups if username in g.get("user-name", [])}

    def user_sro_ids(self, session, username):
        users = session.get_data(USERS).get("users", {}).get("user", [])
        entry = next((u for u in users if u["name"] == username), {})
        raw = entry.get("sro-id", [])
        return [raw] if isinstance(raw, str) else list(raw)

    def other_sudo(self, session):
        enabled = {u["name"] for u in session.get_data(USERS).get("users", {}).get("user", []) if u.get("enabled")}
        return self.members(session, "sudo") & (enabled - {self.default})

    def disable_default(self, session):
        if self.other_sudo(session):
            session.set_item(USERS + f"/user[name='{self.default}']/enabled", "false")
            session.apply_changes(timeout_ms=15000)

    def change(self, session, event, request, module):
        if event == "update" and module == "o-ran-usermgmt":
            passwords = {}
            if session.get_originator_name() == "netopeer2":
                for change in session.get_changes(USERS + "//."):
                    if change.xpath.endswith("/password") and isinstance(change, (sysrepo.ChangeCreated, sysrepo.ChangeModified)):
                        # Datastore copy/commit transports the stored representation.
                        # Hash imports use this same encoding; ordinary input is cleartext.
                        if not re.fullmatch(r"\$6\$[a-zA-Z0-9._]{1,16}\$[a-zA-Z0-9._]{86}", change.value):
                            passwords[change.xpath] = password_hash(change.value)
            users = session.get_data(USERS).get("users", {}).get("user", [])
            for user in users:
                path = USERS + f"/user[name='{user['name']}']/password"
                if path in passwords:
                    user["password"] = passwords[path]
            with self.app.connection.start_session(session.get_datastore()) as old:
                previous = old.get_data(USERS).get("users", {}).get("user", [])
            disabled = any(u["name"] == self.default and not u.get("enabled") for u in previous)
            if not any(u["name"] == self.default and (not disabled or not u.get("enabled")) for u in users):
                self.app.refuse(session, "access-denied", "default account cannot be removed or re-enabled")
            for user in users:
                if not valid_account_name(user["name"]):
                    self.app.refuse(session, "invalid-value",
                                    "account name must be 3-32 ASCII letters or digits starting with a letter; root is reserved for local recovery")
                if user.get("account-type", "PASSWORD") != "PASSWORD":
                    self.app.refuse(session, "operation-not-supported", "only PASSWORD accounts are supported")
                if user.get("enabled") and not user.get("password"):
                    self.app.refuse(session, "invalid-value", "enabled PASSWORD account requires a password")
            running = session.get_datastore() == "running"
            if running or passwords:
                # One UPDATE batch joins the original transaction after NACM.
                # Replace the projection positively: delete + merge would retain
                # omitted users, allowing a disabled account to authenticate.
                with session.get_ly_ctx() as ctx:
                    edit = ctx.create_data_path(AUTH if running else USERS).root()
                    try:
                        for path, value in passwords.items():
                            edit.new_path(path, value)
                        if running:
                            edit.find_one(AUTH).new_meta("ietf-netconf:operation", "replace")
                            for user in ssh_users(users):
                                edit.new_path(AUTH + f"/user[name='{user['name']}']/password/hashed-password",
                                              user["password"]["hashed-password"])
                        session.edit_batch_ly(edit.first_sibling())
                    finally:
                        edit.free()
        elif event == "change" and module == "ietf-netconf-acm":
            nacm_groups = session.get_data(NACM + "/groups").get("nacm", {}).get("groups", {}).get("group", [])
            if any(g["name"] not in self.groups for g in nacm_groups):
                self.app.refuse(session, "invalid-value", "unsupported NACM group")
        key = (module, request)
        if event == "change" and session.get_datastore() == "running" and session.get_originator_name() == "netopeer2" and session.get_user() == self.default:
            with self.app.connection.start_session() as old:
                if self.other_sudo(session) - self.other_sudo(old):
                    with self.lock:
                        self.creating[key] = session.get_netconf_id()
        elif event == "abort":
            with self.lock:
                self.creating.pop(key, None)
        elif event == "done" and session.get_datastore() == "running":
            with self.lock:
                if key in self.creating:
                    self.pending.add(self.creating.pop(key))
            self.app.persist.set()

    def session_end(self, xpath, kind, data, timestamp, private):
        if kind == "realtime":
            with self.lock:
                self.closed.add(int(data["session-id"]))

    def poll(self, session):
        if time.monotonic() < self.retry_after:
            return
        with self.lock:
            # Retain a close arriving between CHANGE and DONE, without retaining
            # unrelated sessions. ABORT never arms account retirement.
            self.closed &= self.pending | set(self.creating.values())
            ready = self.pending & self.closed
            self.pending -= ready
            self.closed -= ready
        if ready:
            try:
                self.disable_default(session)
            except (KeyError, TimeoutError, sysrepo.SysrepoError):
                try:
                    session.discard_changes()
                except Exception:
                    pass
                with self.lock:
                    self.pending |= ready
                    self.closed |= ready
                self.retry_after = time.monotonic() + 1.0

    def chg_password(self, xpath, data, event, private, **info):
        if event != "rpc":
            return
        with self.app.connection.start_session() as session:
            user = next((u for u in session.get_data(USERS).get("users", {}).get("user", []) if u["name"] == info["user"]), {})
            stored = user.get("password", "").replace("_", "/")
            message = None
            if not stored or not hmac.compare_digest(crypt.crypt(data["currentPassword"], stored), stored):
                message = "Current password is incorrect"
            elif data["newPassword"] != data["newPasswordConfirm"]:
                message = "New passwords do not match"
            elif not 8 <= len(data["newPassword"]) <= 128:
                message = "Password length must be 8-128 characters"
            if message:
                return {"status": "Failed", "status-message": message}
            session.set_item(USERS + f"/user[name='{info['user']}']/password", password_hash(data["newPassword"]))
            session.apply_changes()
            with self.app.connection.start_session("startup") as startup:
                startup.copy_config("running")
            return {"status": "Successful", "status-message": "Current user's password is changed successfully"}
