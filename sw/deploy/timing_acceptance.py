# SPDX-License-Identifier: GPL-3.0-or-later
# Copyright (c) 2026 SORU Contributors @ UCSD
"""Named first-version gap acceptance; every other production gate stays intact."""
import hashlib,json,os
from pathlib import Path

def require_board_test(proof):
    assert proof['minimum_setup_slack_ns'] <= 0 and proof['setup_slack_ns'] >= proof['minimum_setup_slack_ns']
    assert min(proof['hold_slack_ns'], proof['pulse_width_slack_ns']) >= 0

def require(proof,accept_timing=False,accept_unfinished=False):
    assert proof['hold_slack_ns']>=0 and proof['pulse_width_slack_ns']>=0 and proof['hold_failing_endpoints']==0 and proof['pulse_failing_endpoints']==0,'Hold/pulse-width requirements are never waived'
    assert proof['clock_completeness']['status']=='PASS','Clock completeness failed'
    assert proof['route_legal'] and proof['unrouted_nets']==0,'Routing must be legal and complete'
    assert proof['switch_pads_within_bound'],'T/R pad bound failed'
    assert proof['whole_strict_status']in ['PASS','NOT_FINISHED'],'A whole strict FAIL removes the candidate'
    if proof['whole_strict_status']=='NOT_FINISHED':
        gate=proof['per_type_gate']
        types=[row['row'] for row in gate['rows']]
        assert types and all(isinstance(name,str) and name for name in types) and len(types)==len(set(types)),'Per-type declarations must be nonempty and unique'
        assert gate['head']==proof['whole_strict_head'] and gate['coverage_count']==len(types) and gate['changed_strict_passed']==gate['changed_strict_total'] and gate['changed_strict_passed']+gate['unchanged_RTL_identical']==len(types) and gate['L3_equals_L4'] is True
        assert proof['whole_strict_statement'].startswith('WHOLE-DESIGN STRICT NOT FINISHED:')
        if not accept_unfinished:raise ValueError('Refusing startup without --accept-whole-strict-not-finished')
    if (proof['setup_slack_ns']<0 or proof['setup_failing_endpoints']>0)and not accept_timing:
        raise ValueError('Refusing startup without --accept-timing-not-met')

def check(release,manifest):
    proof=manifest['verification']
    gaps=proof['whole_strict_status']!='PASS' or proof['setup_slack_ns']<0 or proof['setup_failing_endpoints']>0
    receipt={}
    if gaps:
        path=os.environ.get('ORU_TIMING_ACCEPTANCE_RECEIPT');assert path,'Explicit runner acceptance receipt required'
        receipt=json.loads(Path(path).read_text())
        assert receipt['release_sha256']==hashlib.sha256((Path(release)/'release.json').read_bytes()).hexdigest(),'Acceptance is for another release'
        assert receipt['timing_statement']==manifest['timing_statement'] and receipt.get('whole_strict_statement')==manifest.get('whole_strict_statement')
    require(proof,receipt.get('explicit_operator_flag')=='--accept-timing-not-met'and receipt.get('accepted')is True,receipt.get('explicit_whole_strict_flag')=='--accept-whole-strict-not-finished'and receipt.get('accepted_whole_strict_not_finished')is True)
