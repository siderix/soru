# SPDX-License-Identifier: GPL-3.0-or-later
# Copyright (c) 2026 SORU Contributors @ UCSD
"""Check exported endpoints, reset ties and AXI-Stream peers.

This is release preparation, never an on-board repair. Keep the original export
and the reversal proof beside any corrected metadata; the bitstream is unchanged.
"""
import hashlib
import re
import xml.etree.ElementTree as ET


def declarations(root):
    blocks = {m.get('INSTANCE'): {p.get('NAME') for p in m.findall('PORTS/PORT')}
              for m in root.findall('MODULES/MODULE')}
    external = {p.get('NAME') for p in root.findall('EXTERNALPORTS/PORT')}
    # Vivado uses these two aliases for its declared top-level scalar/interface pins.
    blocks['External_Ports'] = external
    system = root.find('SYSTEMINFO')
    if system is not None:
        blocks[system.get('NAME') + '_imp'] = external
    return blocks


def missing(root):
    blocks = declarations(root)
    return sorted({(c.get('INSTANCE'), c.get('PORT')) for c in root.iter('CONNECTION')
                   if c.get('PORT') not in blocks.get(c.get('INSTANCE'), set())})


def asserted_constant_inputs(root):
    """A constant cannot assert an exported reset/enable input indefinitely."""
    constants={}
    for module in root.findall('MODULES/MODULE'):
        if module.get('MODTYPE')!='xlconstant':continue
        params={p.get('NAME'):p.get('VALUE')for p in module.findall('PARAMETERS/PARAMETER')}
        value=int(params['CONST_VAL'],0)
        for port in module.findall('PORTS/PORT'):
            if port.get('DIR')=='O'and port.get('SIGNAME'):constants[port.get('SIGNAME')]=value
    failures=[]
    for module in root.findall('MODULES/MODULE'):
        params={p.get('NAME'):p.get('VALUE')for p in module.findall('PARAMETERS/PARAMETER')}
        for port in module.findall('PORTS/PORT'):
            signal=port.get('SIGNAME')
            if port.get('DIR')!='I'or signal not in constants:continue
            name=port.get('NAME');polarity=port.get('POLARITY')
            if module.get('MODTYPE')=='proc_sys_reset'and name in ('aux_reset_in','ext_reset_in'):
                key='C_AUX_RESET_HIGH'if name=='aux_reset_in'else 'C_EXT_RESET_HIGH'
                active=int(params[key],0)
            elif port.get('SIGIS')in ('rst','ce','enable')and polarity in ('ACTIVE_HIGH','ACTIVE_LOW'):
                active=int(polarity=='ACTIVE_HIGH')
            else:continue
            width=abs(int(port.get('LEFT','0'))-int(port.get('RIGHT','0')))+1
            mask=(1<<width)-1;value=constants[signal]&mask
            if (value!=0 if active else value!=mask):failures.append((module.get('INSTANCE'),name,signal,active))
    assert not failures,'HWH_ASSERTED_CONSTANT_INPUT: '+repr(failures)


def axis_links(root, hdl=None):
    """Inspect actual advertised peers; never infer a second stream map by name."""
    instances={}
    if hdl is not None:
        for match in re.finditer(r'(?ms)^\s*[\w$]+\s+([\w$]+)\s*\((.*?)\);',hdl):
            instances[match[1]]=dict(re.findall(r'\.([\w$]+)\s*\((.*?)\)',match[2],re.S))
    buses={}
    scalar=[]
    outputs={}
    for module in root.findall('MODULES/MODULE'):
        if module.get('MODTYPE')=='xlconstant':continue
        for pin in module.findall('PORTS/PORT'):
            if pin.get('DIR')=='O'and pin.get('SIGNAME'):
                outputs.setdefault(pin.get('SIGNAME'),[]).append((module.get('INSTANCE'),'scalar',pin))
    for module in root.findall('MODULES/MODULE'):
        for interface in module.findall('BUSINTERFACES/BUSINTERFACE'):
            if interface.get('VLNV')!='xilinx.com:interface:axis:1.0':continue
            bus=interface.get('BUSNAME')
            for mapping in interface.findall('PORTMAPS/PORTMAP'):
                logical=mapping.get('LOGICAL')
                if logical not in ('TREADY','TVALID','TLAST'):continue
                physical=mapping.get('PHYSICAL')
                pin=module.find("PORTS/PORT[@NAME='%s']"%physical)
                assert pin is not None,('AXIS port map lacks declaration',module.get('INSTANCE'),physical)
                endpoint=(module.get('INSTANCE'),interface.get('NAME'),pin)
                if not bus or bus=='__NOC__':
                    if pin.get('DIR')=='I':scalar.append((logical,endpoint))
                else:buses.setdefault((bus,logical),[]).append(endpoint)
    # Scalar-wired streams have no BUSNAME; use their actual declared driver.
    # Constant-only standalone ports have no peer and stay outside this rule.
    for logical,endpoint in scalar:
        signal=endpoint[2].get('SIGNAME');drivers=outputs.get(signal,[])
        if drivers:buses.setdefault(('scalar:'+signal,logical),list(drivers)).append(endpoint)
    rows=[]
    for (bus,logical),pins in sorted(buses.items()):
        drivers=[p for p in pins if p[2].get('DIR')=='O']
        for owner,interface,pin in pins:
            if pin.get('DIR')!='I' or not drivers:continue
            assert len(drivers)==1,('AXIS requires one driver',bus,logical)
            source=drivers[0];name=pin.get('NAME');expression=None
            if hdl is not None:
                assert owner in instances and name in instances[owner],('HDL_AXIS_INPUT_MISSING',owner,name)
                expression=re.sub(r'\s+','',instances[owner][name])
            literal=expression is not None and bool(re.fullmatch(r"(?:[0-9]+)?'[sS]?[bBoOdDhH][0-9a-fA-F_xXzZ?]+|'[01]|[01]",expression))
            connected=bool(pin.get('SIGNAME')) and pin.get('SIGNAME')==source[2].get('SIGNAME')
            rows.append(dict(bus=bus,signal=logical,source=source[0]+'/'+source[1]+'/'+source[2].get('NAME'),
                input=owner+'/'+interface+'/'+name,source_net=source[2].get('SIGNAME'),input_net=pin.get('SIGNAME'),
                hdl_input=expression,literal=literal,connected=connected,verdict='WRONG'if literal or not connected else 'CONNECTED'))
    return rows


def validate(data, hdl=None):
    root = ET.fromstring(data)
    asserted_constant_inputs(root)
    absent = missing(root)
    assert not absent, 'HWH_UNDECLARED_ENDPOINT: ' + repr(absent)
    bad=[row for row in axis_links(root,hdl)if row['verdict']=='WRONG']
    assert not bad,'HWH_AXIS_HANDSHAKE: '+repr(bad)
    return root


def semantic(root):
    return ET.canonicalize(ET.tostring(root, encoding='unicode'), strip_text=True)


def prepare(data, hdl=None):
    root = ET.fromstring(data)
    before = semantic(root)
    absent = missing(root)
    additions = []
    if absent:
        assert set(absent) <= {('ps', 'saxigp0_aruser'), ('ps', 'saxigp0_awuser')}, \
            'HWH_UNDECLARED_ENDPOINT: ' + repr(absent)
        ps = root.find("MODULES/MODULE[@INSTANCE='ps']")
        constant = root.find("MODULES/MODULE[@INSTANCE='const_1_0']")
        assert ps.get('MODTYPE') == 'zynq_ultra_ps_e'
        assert constant is not None and constant.get('MODTYPE') == 'xlconstant'
        parameters = {p.get('NAME'): p.get('VALUE') for p in constant.findall('PARAMETERS/PARAMETER')}
        assert int(parameters['CONST_VAL'], 0) == 0 and int(parameters['CONST_WIDTH']) == 1
        source = constant.find("PORTS/PORT[@NAME='dout']")
        signal = source.get('SIGNAME')
        assert source.get('DIR') == 'O' and signal == 'const_1_0_dout'
        for instance, pin in absent:
            owners = [port for port in root.iter('PORT')
                      if port.find(f"CONNECTIONS/CONNECTION[@INSTANCE='{instance}'][@PORT='{pin}']") is not None]
            assert owners == [source], 'Repair requires exactly one verified constant driver'
            attributes = dict(DIR='I', LEFT='0', NAME=pin, RIGHT='0', SIGIS='undef', SIGNAME=signal)
            node = ET.SubElement(ps.find('PORTS'), 'PORT', attributes)
            additions.append(node)
        output = ET.tostring(root, encoding='utf-8', xml_declaration=True)
        validate(output,hdl)
        for node in additions:
            ps.find('PORTS').remove(node)
        assert semantic(root) == before, 'HWH repair changed more than its added declarations'
    else:
        validate(data,hdl)
        output = data
    digest = lambda value: hashlib.sha256(value).hexdigest()
    proof=dict(format='siderix-hwh-endpoint-proof-v1', original_sha256=digest(data),
               packaged_sha256=digest(output), added_ports=[dict(n.attrib) for n in additions],
               reversal_semantically_equal=True, bitstream_modified=False)
    if hdl is not None:
        proof.update(generated_hdl_sha256=digest(hdl.encode()),axis_handshake_inputs_checked=len(axis_links(ET.fromstring(output),hdl)))
    return output,proof


if __name__ == '__main__':
    import argparse
    import json
    from pathlib import Path
    parser = argparse.ArgumentParser(description=__doc__)
    commands = parser.add_subparsers(dest='command', required=True)
    check = commands.add_parser('check'); check.add_argument('input', type=Path); check.add_argument('--hdl',type=Path)
    author = commands.add_parser('prepare'); author.add_argument('--hdl',type=Path)
    for name in ('input', 'output', 'original', 'proof'):
        author.add_argument(name, type=Path)
    args = parser.parse_args()
    data = args.input.read_bytes()
    hdl = args.hdl.read_text() if args.hdl is not None else None
    if args.command == 'prepare':
        output, proof = prepare(data,hdl)
        paths = (args.output, args.original, args.proof)
        assert len({p.resolve() for p in (*paths, args.input)}) == 4
        assert all(not p.exists() for p in paths), 'Refusing to replace HWH evidence'
        with args.original.open('xb') as stream: stream.write(data)
        with args.output.open('xb') as stream: stream.write(output)
        with args.proof.open('x') as stream: stream.write(json.dumps(proof, indent=2)+'\n')
        validate(args.output.read_bytes(),hdl)
    else:
        validate(data,hdl)
    print('PASS HWH endpoint declarations: ' + str(getattr(args, 'output', args.input)))
