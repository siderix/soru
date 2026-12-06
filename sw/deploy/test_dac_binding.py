# SPDX-License-Identifier: GPL-3.0-or-later
# Copyright (c) 2026 SORU Contributors @ UCSD
"""Actual pinned private binding, typed CFFI callbacks; no ARM library or MMIO."""
from contextlib import nullcontext
import hashlib
import importlib.util
import io
import os
from pathlib import Path
import re
import sys
from types import SimpleNamespace
from unittest.mock import patch

import cffi
import pytest
import oru_board  # Select the same shared host modules as the runner.
import radio_time_bootstrap as bootstrap
import rfdc_binding

pytestmark=pytest.mark.skipif('RFDC_TEST_BASE' not in os.environ,
    reason='requires pinned PYNQ base, as the existing private-binding gate does')


@pytest.fixture
def binding(tmp_path):
    installed=tmp_path/'installed';installed.mkdir()
    for name in ('__init__.py','xrfdc_functions.c'):
        data=(Path(os.environ['RFDC_TEST_BASE'])/name).read_bytes()
        assert hashlib.sha256(data).hexdigest()==rfdc_binding.BASE[name]
        (installed/name).write_bytes(data)
    (installed/'libxrfdc.so').write_bytes(b'host callback library stand-in')
    base=dict(rfdc_binding.BASE,**{'libxrfdc.so':rfdc_binding.digest(installed/'libxrfdc.so')})
    with patch.object(rfdc_binding,'BASE',base):
        record=rfdc_binding.prepare_private(tmp_path/'private',installed)
    assert record['native_library_unchanged']
    package=tmp_path/'private/xrfdc';header=(package/'xrfdc_functions.c').read_text()
    ffi=cffi.FFI();library=SimpleNamespace(XRFDC_DAC_TILE=1)
    # Real FFI cdef/new/callback/type checks; only dlopen is replaced.
    ffi.dlopen=lambda _:library
    spec=importlib.util.spec_from_file_location('xrfdc',package/'__init__.py')
    module=importlib.util.module_from_spec(spec)
    with patch.object(cffi,'FFI',return_value=ffi),patch.dict(sys.modules,
            xrfdc=module,pynq=SimpleNamespace(DefaultIP=type('DefaultIP',(),{})),
            wurlitzer=SimpleNamespace(pipes=lambda:nullcontext((io.StringIO(),io.StringIO())))):
        spec.loader.exec_module(module)
        rf=object.__new__(module.RFdc);rf._instance=ffi.new('XRFdc *')
        tile=module.RFdcDacTile(rf,2);rf.dac_tiles=[None,None,tile]
        block=tile.blocks[1];calls=[]
        state=dict(mixer=dict(Freq=-307.02,PhaseOffset=0.,EventSource=2,CoarseMixFreq=16,
            MixerMode=3,FineMixerScale=2,MixerType=2),qmc=dict(EnablePhase=0,EnableGain=0,
            GainCorrectionFactor=1.,PhaseCorrectionFactor=0.,OffsetCorrectionFactor=0,EventSource=2),
            current=19993,nyquist=2,decoder=1)
        def register(name,implementation):
            # Derive the callback ABI from the REAL declarations, not a duplicate signature.
            args=re.search(r'u32 XRFdc_'+name+r'\s*\(([^;]*)\);',header).group(1)
            def call(instance,*values):
                calls.append((name,instance,*values))
                return implementation(*values)
            setattr(library,'XRFdc_'+name,ffi.callback('u32('+args+')',call))
        def get_struct(kind,ctype,_type,_tile,_block,value):
            value[0]=ffi.new(ctype+' *',state[kind])[0];return 0
        def set_struct(kind,_type,_tile,_block,value):
            state[kind]={key:getattr(value[0],key) for key in state[kind]}
            if kind=='mixer' and state[kind]['MixerType']==2:state[kind]['CoarseMixFreq']=0
            return 0
        for kind,ctype,name in [('mixer','XRFdc_Mixer_Settings','MixerSettings'),('qmc','XRFdc_QMC_Settings','QMCSettings')]:
            register('Get'+name,lambda *args,k=kind,t=ctype:get_struct(k,t,*args))
            register('Set'+name,lambda *args,k=kind:set_struct(k,*args))
        def get_scalar(kind,*args):args[-1][0]=state[kind];return 0
        for name,kind in [('NyquistZone','nyquist'),('DecoderMode','decoder'),('OutputCurr','current')]:
            register('Get'+name,lambda *args,k=kind:get_scalar(k,*args))
        register('UpdateEvent',lambda *_:0)
        def current(_tile,_block,value):
            if not 2250<=value<=40500:return 1
            state['current']=int(int((value-1400)/43.75)*43.75+1400);return 0
        register('SetDACVOP',current)
        yield SimpleNamespace(module=module,rf=rf,block=block,calls=calls,state=state,register=register)


def test_actual_property_fails_and_typed_driver_helper_works(binding):
    with pytest.raises(TypeError,match='int'):_=binding.block.OutputCurr
    assert bootstrap._dac_output_current(binding.block)==19993
    binding.block.SetDACVOP(40500)
    assert bootstrap._dac_output_current(binding.block)==40468
    binding.register('GetOutputCurr',lambda *_:1)
    with pytest.raises(RuntimeError,match='XRFdc_GetOutputCurr'):
        bootstrap._dac_output_current(binding.block)


def test_all_level_calls_through_actual_binding_types(binding):
    block=binding.block;calls=binding.calls;instance=binding.rf._instance
    mixer=dict(block.MixerSettings);assert mixer==binding.state['mixer']
    block.MixerSettings=dict(mixer,FineMixerScale=1)
    assert block.MixerSettings['FineMixerScale']==1
    block.UpdateEvent(binding.module.EVENT_MIXER)
    qmc=dict(block.QMCSettings);assert qmc==binding.state['qmc']
    block.QMCSettings=dict(qmc,EnableGain=1,GainCorrectionFactor=16383/8192)
    assert block.QMCSettings['GainCorrectionFactor']==16383/8192
    assert block.NyquistZone==2 and block.DecoderMode==1
    block.SetDACVOP(40500);assert bootstrap._dac_output_current(block)==40468
    expected=['GetMixerSettings','SetMixerSettings','GetMixerSettings','UpdateEvent',
              'GetQMCSettings','SetQMCSettings','GetQMCSettings','GetNyquistZone',
              'GetDecoderMode','SetDACVOP','GetOutputCurr']
    assert [c[0] for c in calls]==expected
    for name,actual_instance,*args in calls:
        assert actual_instance==instance
        prefix=[2,1] if name in ('GetDecoderMode','SetDACVOP','GetOutputCurr') else [1,2,1]
        assert args[:len(prefix)]==prefix


def test_level_step_receipt_and_fatal_driver_error_with_actual_binding(binding):
    ports={'DAC_A':dict(kind='dac',tile=2,driver_block=1)};receipts=[]
    with patch.dict(os.environ,{},clear=True):
        bootstrap.configure_dac_levels(binding.rf,ports,{},receipts.append)
    doc=receipts[0]
    assert doc['status']=='PASS' and doc['output_current_readback']=='driver call'
    assert doc['transmit']['DAC_A']['current_ua']==dict(requested=40500,expected_quantized=40468,actual=40468)
    binding.register('GetOutputCurr',lambda *_:1);receipts.clear()
    with pytest.raises(RuntimeError,match='OutputCurr'):
        bootstrap.configure_dac_levels(binding.rf,ports,{},receipts.append)
    assert receipts[0]['status']=='REFUSED' and receipts[0]['refusals']==1
    assert 'OutputCurr' in receipts[0]['error']
