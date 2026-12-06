# SPDX-License-Identifier: GPL-3.0-or-later
# Copyright (c) 2026 SORU Contributors @ UCSD
"""Runner-selected private AMD MTS Python/CFFI binding; never replace the system.

Only the two reviewed binding files change. The installed native library and
all copied helper files stay byte-identical. No RFdc instance or MMIO here.
"""
import hashlib
import importlib
import importlib.util
import json
import os
from pathlib import Path
import shutil
import subprocess
import sys

SOURCE='https://raw.githubusercontent.com/Xilinx/RFSoC-MTS/f8e93e7f89d0e80f0e4edf5a2ea4b45f0fcd6d3d/boards/patches/xrfdc_mts.patch'
PROVENANCE=dict(origin='Xilinx/RFSoC-MTS',commit=SOURCE.split('/')[5],
    file=SOURCE.split('/',6)[6],url=SOURCE,selection='Only Python / CFFI hunks; no installer, Makefile or native-library change',
    upstream_license='MIT',upstream_copyright='Copyright © 2023 Advanced Micro Devices, Inc.',
    files={
        '__init__.py':dict(license='BSD-3-Clause',copyright='Copyright (c) 2018, Xilinx, Inc.'),
        'xrfdc_functions.c':dict(license='MIT',copyright='Copyright (C) 2021 Xilinx, Inc.  All rights reserved.')})
BASE={
    '__init__.py':'8d6994ef3600b084d05ccb731b7e7d4b2b76424d335ba58a0dfa36054ee80e26',
    'xrfdc_functions.c':'cc47d99d7f995dbf4df1a0978d7e23fb3013641a2816fd22d7f70c8bda061589',
    'libxrfdc.so':'80deec787c95da6c910dfad4baae83d7878e7798c0e9b638f4ad0a8521b823b6'}

def digest(path):return hashlib.sha256(path.read_bytes()).hexdigest()

def prepare_private(output,installed=None):
    output=Path(output)
    if installed is None and not os.environ.get('ORU_RFDC_BINDING'):
        try:
            native=importlib.import_module('xrfdc')
            if callable(getattr(native.RFdc,'mts_adc',None)) and callable(getattr(native.RFdc,'mts_dac',None)):
                # PYNQ 4.0.0+ ships native AMD MTS in system xrfdc; use it directly.
                return dict(status='NATIVE_MTS',native_mts=True,private=False,
                            module=getattr(native,'__file__','xrfdc'),
                            native_library_unchanged=True,hardware_qualified=False)
        except Exception:
            pass
    if output.exists():
        verify_private(output)
        return json.loads((output/'binding.json').read_text())
    if installed is None:
        spec=importlib.util.find_spec('xrfdc')
        assert spec and spec.origin,'RFDC_MTS_BASE_MISSING: installed xrfdc required'
        installed=Path(spec.origin).parent
    installed=Path(installed).resolve()
    for name,expected in BASE.items():
        assert digest(installed/name)==expected, 'RFDC_MTS_BASE_MISMATCH: '+name
    patch=Path(__file__).with_name('xrfdc_mts.patch')
    # Only the reviewed Python/CFFI patch, no Makefile, installer or library rebuild.
    assert patch.read_text().count('diff --git ')==2
    output.mkdir(parents=True)
    shutil.copytree(installed,output/'xrfdc',ignore=shutil.ignore_patterns('__pycache__','*.pyc'))
    subprocess.run(['patch','--batch','--forward','--fuzz=0','-p5','-d',str(output),'-i',str(patch.resolve())],check=True,capture_output=True,text=True)
    package=output/'xrfdc'
    for path in package.rglob('*'):
        if path.is_file()and path.name not in ('__init__.py','xrfdc_functions.c'):
            assert path.read_bytes()==(installed/path.relative_to(package)).read_bytes(),str(path)
    assert digest(package/'libxrfdc.so')==BASE['libxrfdc.so']
    record=dict(status='PREPARED',source=SOURCE,provenance=PROVENANCE,patch_sha256=digest(patch),installed=str(installed),
        base_sha256=BASE,private_sha256={str(p.relative_to(package)):digest(p)for p in package.rglob('*')if p.is_file()},
        native_library_unchanged=True,hardware_qualified=False)
    from startup_trace import write_json
    write_json(output/'binding.json',record)
    return record

def verify_private(output):
    output=Path(output);record=json.loads((output/'binding.json').read_text())
    assert record['base_sha256']==BASE,'RFDC_MTS_BASE_IDENTITY'
    for name,expected in BASE.items():assert digest(Path(record['installed'])/name)==expected,'RFDC_MTS_BASE_MISMATCH: '+name
    assert record['patch_sha256']==digest(Path(__file__).with_name('xrfdc_mts.patch')),'RFDC_MTS_PATCH_IDENTITY'
    for name,expected in record['private_sha256'].items():
        assert digest(output/'xrfdc'/name)==expected,'RFDC_MTS_PRIVATE_MISMATCH: '+name
    assert digest(output/'xrfdc/libxrfdc.so')==BASE['libxrfdc.so'],'RFDC_MTS_LIBRARY_CHANGED'
    return record

def require_mts():
    private=os.environ.get('ORU_RFDC_BINDING')
    if private:
        verify_private(private)
        expected=(Path(private)/'xrfdc/__init__.py').resolve()
        if 'xrfdc'in sys.modules:assert Path(sys.modules['xrfdc'].__file__).resolve()==expected,'RFDC_MTS_MIXED_IMPORT'
        sys.path.insert(0,str(Path(private).resolve()))
    module=importlib.import_module('xrfdc')
    missing=[name for name in ('mts_adc','mts_dac')if not callable(getattr(module.RFdc,name,None))]
    if missing:raise RuntimeError('RFDC_MTS_CAPABILITY_MISSING: xrfdc lacks AMD MTS support: '+', '.join(missing))
    if private:assert Path(module.__file__).resolve()==expected,'RFDC_MTS_PRIVATE_NOT_SELECTED'
    return dict(status='PASS',module=getattr(module,'__file__','mocked RFDC class'),private=bool(private),mts_adc=True,mts_dac=True)
