# SPDX-License-Identifier: GPL-3.0-or-later
# Copyright (c) 2026 SORU Contributors @ UCSD
"""Reproduce lost carrier notifications after the observed sysrepo timeout.

Extract the actual method so these focused failure/recovery checks need no FPGA
or sysrepo installation. Native management tests still qualify the integration.
"""
from pathlib import Path
import ast
import copy
import json
import threading
from types import SimpleNamespace, MethodType

HERE = Path(__file__).resolve().parent
E = HERE.parent / 'ru'

class Timeout(Exception):
    pass

def method(path, clock, traces):
    tree = ast.parse(path.read_text())
    cls = next(n for n in tree.body if isinstance(n, ast.ClassDef) and n.name == 'CarrierController')
    function = next(n for n in cls.body if isinstance(n, ast.FunctionDef) and n.name == 'notify')
    module = ast.Module(body=[function], type_ignores=[])
    namespace = {'time': SimpleNamespace(monotonic=lambda: clock[0]),
                 'sysrepo': SimpleNamespace(SysrepoTimeOutError=Timeout),
                 'faulthandler': SimpleNamespace(dump_traceback=lambda **kw: traces.append('dump')),
                 'json': json, 'sys': __import__('sys')}
    exec(compile(ast.fix_missing_locations(module), str(path), 'exec'), namespace)
    return namespace['notify']

class Session:
    def __init__(self, fail_at, error=Timeout):
        self.fail_at, self.error = fail_at, error
        self.calls, self.delivered, self.hook = 0, [], None
    def __enter__(self):
        return self
    def __exit__(self, *args):
        return False
    def notification_send(self, path, value, strict):
        assert strict
        self.calls += 1
        if self.calls == self.fail_at:
            if self.hook:
                self.hook()
            raise self.error('EV ORIGIN: SHM event "oper get" processing timed out')
        self.delivered.append((path, copy.deepcopy(value)))

def controller(path, fail_at=1, error=Timeout):
    clock, traces = [0.0], []
    session = Session(fail_at, error)
    c = SimpleNamespace(lock=threading.RLock(), pending={('tx', 'tx0'): {'state'}, ('rx', 'rx0'): {'state'}},
        states={('tx', 'tx0'): 'READY', ('rx', 'rx0'): 'READY'}, notifying=set(), notification_retry_after=0.0,
        availability=lambda key: [None], app=SimpleNamespace(connection=SimpleNamespace(start_session=lambda: session)))
    c.notify = MethodType(method(path, clock, traces), c)
    return c, session, clock, traces

candidate = HERE / 'ru_mplane.py'

c, session, clock, traces = controller(candidate)
c.notify()
assert len(c.pending) == 2 and not c.notifying and traces == ['dump']
clock[0] = .5
c.notify()
assert session.calls == 1, 'Retry backoff ignored'
c.states[('rx', 'rx0')] = 'DISABLED'
clock[0] = 1.1
c.notify()
assert not c.pending and len(session.delivered) == 2
assert session.delivered[-1][1]['rx-array-carriers'][0]['state'] == 'DISABLED'

c, session, clock, traces = controller(candidate, fail_at=2)
session.hook = lambda: c.pending.setdefault(('rx', 'rx0'), set()).add('availability-status')
c.notify()
assert c.pending == {('rx', 'rx0'): {'state', 'availability-status'}}
clock[0] = 1.1
c.notify()
assert not c.pending and len(session.delivered) == 2
assert sum('/o-ran-uplane-conf:tx-' in p for p, v in session.delivered) == 1

c, session, clock, traces = controller(candidate, error=ValueError)
try:
    c.notify()
except ValueError:
    pass
else:
    raise AssertionError('Unrelated notification error was hidden')
result = {'status': 'PASS',
    'candidate_checks': ['timeout retains all uncompleted carrier updates',
        'retry is delayed for one second', 'retry uses the latest actual carrier state',
        'concurrent pending leaves are preserved', 'completed carrier is not resent',
        'non-timeout errors remain errors', 'timeout keeps a thread-trace diagnostic'],
    'scope': __doc__}
print(json.dumps(result, indent=2))
