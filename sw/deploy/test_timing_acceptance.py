# SPDX-License-Identifier: GPL-3.0-or-later
# Copyright (c) 2026 SORU Contributors @ UCSD
"""Declared gate-table coverage, with every timing/strict receipt rule retained."""
from copy import deepcopy
import hashlib
import json

import pytest
from timing_acceptance import require, check

# Type names from the legacy gate and the four-chain compiler-plan inventory.
LEGACY = ('dl-grid', 'merge', 'dl-codec', 'eth_output', 'rx-buffer', 'rx-radio',
          'control', 'dl-parser', 'dl-frame', 'tx-radio', 'ul-packetizer',
          'dl-engine', 'ul-engine', 'ul-path', 'uplane_rx')
FOUR_CHAIN = ('control', 'dl_codec', 'dl_engine', 'dl_frame', 'dl_grid', 'dl_parser',
              'eth_output', 'eth_tx_merge', 'rx_buffer', 'rx_radio', 'tx_radio',
              'ul_ack_join', 'ul_engine', 'ul_grant_route', 'ul_packet_join',
              'ul_packetizer', 'ul_path', 'ul_report_join', 'uplane_rx')


def proof(types):
    changed = len(types) - 9
    return dict(hold_slack_ns=.1, pulse_width_slack_ns=.1, hold_failing_endpoints=0,
                pulse_failing_endpoints=0, clock_completeness=dict(status='PASS'),
                route_legal=True, unrouted_nets=0, switch_pads_within_bound=True,
                whole_strict_status='NOT_FINISHED', whole_strict_head='fixture',
                whole_strict_statement='WHOLE-DESIGN STRICT NOT FINISHED: fixture',
                setup_slack_ns=-.1, setup_failing_endpoints=1,
                per_type_gate=dict(head='fixture', status='PASS', coverage_count=len(types),
                    changed_strict_passed=changed, changed_strict_total=changed,
                    unchanged_RTL_identical=len(types)-changed, L3_equals_L4=True,
                    rows=[dict(row=name, status='PASS') for name in types]))


@pytest.mark.parametrize('types', [LEGACY, FOUR_CHAIN], ids=['15-type', '19-type'])
def test_declared_design_types_keep_both_explicit_flags(types):
    p = proof(types)
    require(p, True, True)
    with pytest.raises(ValueError, match='accept-whole-strict-not-finished'):
        require(p, True)
    with pytest.raises(ValueError, match='accept-timing-not-met'):
        require(p, False, True)
    for field, value in dict(head='another-head', coverage_count=len(types)-1,
            changed_strict_passed=0, changed_strict_total=0,
            unchanged_RTL_identical=0, L3_equals_L4=False).items():
        invalid = deepcopy(p); invalid['per_type_gate'][field] = value
        with pytest.raises(AssertionError):
            require(invalid, True, True)
    for rows in ([], p['per_type_gate']['rows'][:-1],
                 p['per_type_gate']['rows'] + p['per_type_gate']['rows'][:1], [dict(row='')]):
        invalid = deepcopy(p); invalid['per_type_gate']['rows'] = rows
        with pytest.raises(AssertionError):
            require(invalid, True, True)


@pytest.mark.parametrize('types', [LEGACY, FOUR_CHAIN], ids=['15-type', '19-type'])
def test_declared_design_types_keep_release_bound_receipt_checks(types, tmp_path, monkeypatch):
    p = proof(types)
    manifest = dict(verification=p, timing_statement='TIMING NOT MET: fixture',
                    whole_strict_statement=p['whole_strict_statement'])
    release = tmp_path/'release.json'; release.write_text('fixture release')
    receipt = dict(release_sha256=hashlib.sha256(release.read_bytes()).hexdigest(),
                   timing_statement=manifest['timing_statement'],
                   whole_strict_statement=manifest['whole_strict_statement'], accepted=True,
                   explicit_operator_flag='--accept-timing-not-met',
                   accepted_whole_strict_not_finished=True,
                   explicit_whole_strict_flag='--accept-whole-strict-not-finished')
    path = tmp_path/'acceptance.json'; path.write_text(json.dumps(receipt))
    monkeypatch.delenv('ORU_TIMING_ACCEPTANCE_RECEIPT', raising=False)
    with pytest.raises(AssertionError, match='acceptance receipt'):
        check(tmp_path, manifest)
    monkeypatch.setenv('ORU_TIMING_ACCEPTANCE_RECEIPT', str(path))
    check(tmp_path, manifest)
    for field, value in dict(release_sha256='another-release', timing_statement='another timing',
                             whole_strict_statement='another strict statement').items():
        path.write_text(json.dumps({**receipt, field:value}))
        with pytest.raises(AssertionError):
            check(tmp_path, manifest)
    for field, value in dict(explicit_operator_flag=None, accepted=False,
                             explicit_whole_strict_flag=None, accepted_whole_strict_not_finished=False).items():
        path.write_text(json.dumps({**receipt, field:value}))
        with pytest.raises(ValueError, match='accept-'):
            check(tmp_path, manifest)
