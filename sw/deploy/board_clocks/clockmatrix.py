#!/usr/bin/env python3
# SPDX-License-Identifier: GPL-3.0-or-later
# Copyright (c) 2026 SORU Contributors @ UCSD
"""Volatile ZCU208 Q11 startup for ClockMatrix FW 4.8.7; no EEPROM/FW writes."""
from dataclasses import dataclass
from fractions import Fraction
import json
import hashlib
import os
import re
from pathlib import Path
import time


@dataclass(frozen=True)
class Register:
    name: str
    address: int
    data: bytes
    mask: bytes


def load_config(path):
    deployment=json.loads(Path(path).read_text())
    config=dict(deployment['clockmatrix'])
    config['dco']=dict(config['dco'])
    if os.environ.get('ORU_CLOCKMATRIX_FOD1_HZ'):
        config['dco']['fod_hz']=int(os.environ['ORU_CLOCKMATRIX_FOD1_HZ'])
    assert config['firmware']=='4.8.7'
    config['gt_reference_hz']=deployment['clocks']['gt_reference_hz']
    return config


# FW4.8.7 register families (PG tables121, 250, 276, 323). Exclusive
# register ends split vendor bursts so each trigger gets its own 200 us wait.
DPLL_BASES=(0xc3b0,0xc400,0xc438,0xc480,0xc4b8,0xc500,0xc538,0xc580)
CTRL_BASES=(0xc600,0xc63c,0xc680,0xc6bc,0xc700,0xc73c,0xc780,0xc7bc)
OUTPUT_BASES=(0xca14,0xca24,0xca34,0xca44,0xca54,0xca64,0xca80,0xca90,0xcaa0,0xcab0,0xcac0,0xcad0)
RESERVED=((0xc170,8),(0xc180,8),(0xcf40,16),(0xcf60,8))


def configuration(config):
    """Official AMD bytes; preserve reserved fields and serialize triggers."""
    name=config['profile'];assert Path(name).name==name
    env_profile=os.environ.get('ORU_CLOCKMATRIX_PROFILE')
    profile_path=Path(env_profile) if env_profile else (Path(__file__).with_name('clocks')/name)
    if not profile_path.is_file():
        raise FileNotFoundError(
            f"Missing ClockMatrix base profile {profile_path}. "
            f"Obtain {name} from AMD BoardUI (RDF0562 / XTP600), verify SHA-256 "
            f"{config['profile_sha256']}, and place it at {Path(__file__).with_name('clocks')/name} "
            f"or set ORU_CLOCKMATRIX_PROFILE=/path/to/{name}."
        )
    source=profile_path.read_bytes()
    assert hashlib.sha256(source).hexdigest()==config['profile_sha256'], 'official profile hash mismatch'
    page=None;image={};bursts=[]
    for line in source.decode().splitlines():
        if not line.strip() or line.startswith('#'):continue
        m=re.fullmatch(r'Size: 0x([0-9A-Fa-f]+), Offset: ([0-9A-Fa-f]+), Data: 0x([0-9A-Fa-f]+)',line)
        assert m, 'malformed official profile row'
        n,offset=int(m[1],16),int(m[2],16);data=bytes.fromhex(m[3])
        assert len(data)==n and offset+n<=256
        if offset==0xfc:
            assert n==4 and data[0]==0 and data[2:]==b'\x10\x20'
            page=data[1];continue
        assert page is not None
        address=page*256+offset
        assert 0xc160<=address and address+n<=0xcf6e, 'unexpected profile write range'
        assert all(address+i not in image for i in range(n))
        image.update(enumerate(data,address));bursts.append((address,data))
    # No reset, OTP, EEPROM command, serial-mode change or GPIO output drive.
    assert all(image.get(a,0)==0 for a in range(0xcf68,0xcf6e))
    assert all(image.get(a,0)==0 for a in range(0xcae0,0xcae9))
    def value(a,n):return int.from_bytes(bytes(image[a+i] for i in range(n)),'little')
    def frequency(a):return Fraction(value(a,6),value(a+6,2) or 1)
    assert frequency(0xc1a4)==54000000 and value(0xc1ac,2)==0x407d
    assert frequency(0xc194)==38400000
    assert image[0xca13]&1 and frequency(0xc79c)/value(0xcad0,4)==config['gt_reference_hz']
    assert (image[0xcad8],image[0xcad9])==(0x41,0x20)
    # Board-owned delta from the pinned bootstrap: independent Q3/DPLL1.
    # FW4.8.7 tables211/220/268/295/324; Q11/DPLL6 stay unchanged.
    dco=config['dco']
    assert (dco['dpll'],dco['output'],dco['divider'])==(1,3,64)
    # Allow +/-200 ppm static XO trim around 640 MHz so wide-offset boards
    # (e.g. ZCU216 -76.25 ppm XO) center within the +/-50 ppm VCXO pull range.
    assert 639872000<=int(dco['fod_hz'])<=640128000, 'FOD1 outside +/-200 ppm of 640 MHz'
    assert 0<dco['max_adj_ppb']<=50000
    delta={0xc658:(dco['fod_hz']*65535).to_bytes(6,'little')+b'\xff\xff',
           0xca44:dco['divider'].to_bytes(4,'little'),
           0xc42c:b'\x00\x00', 0xc437:bytes([(image[0xc437]&~0x3f)|0x10]),
           0xc840:bytes(6)}
    for a,data in delta.items():image.update(enumerate(data,a))
    bursts=[(a,bytes(image[a+i] for i in range(len(data)))) for a,data in bursts]
    # Restore documented XO/APLL/SYS_DPLL-before-other-modules ordering.
    critical=((0xc194,8),(0xc19c,18),(0xc5b8,29))
    ends={a+n for a,n in critical}|{a for a,n in critical}
    ends.update(range(0xc165,0xc16a))
    ends.update(base+0x38 for base in DPLL_BASES)
    ends.add(0xc3b0)  # last reference monitor trigger precedes DPLL0.
    ends.update(base+16 for base in (0xcc00,0xcc10,0xcc20,0xcc30))
    for base in CTRL_BASES:
        ends.update(base+x for x in (1,2,3,4,6,8,9,10,12,14,15,16,18,20,25,26,28,36,40,48,54,56,58,59,60))
    ends.update(0xc800+x for x in (1,2,3,6,8,9,10,12,14,15,16,18,20,22,23))
    for base in OUTPUT_BASES:ends.update(base+x for x in (4,8,9,10,16))
    ends.update((0xca13,0xca14))
    # PG full-byte RESERVED/R/O rows and no-op serial/EEPROM modules are
    # observed, never written. The official file contains default zeros here.
    preserve=list(RESERVED)+[(0xc5d2,1),(0xcae0,9),(0xcf68,6)]
    preserve += [(0xc838+8*i+6,2) for i in range(8)]
    preserve += [(base+x,1) for base in (0xcc00,0xcc10,0xcc20,0xcc30) for x in (11,12,14)]
    preserve += [(base,12) for base in (0xcc40,0xcc50,0xcc60,0xcc80,0xcc90,0xcca0,0xccb0,0xccc0)]
    masks={a:0 for base,n in preserve for a in range(base,base+n)}
    masks.update(enumerate((0xbf,0x3f,0xff,0x7f,1,0xff,0xff,0xff),0xc19c))
    if not image[0xc19c] & 0x80:
        # FW4.8.7 tables146/155: GLOBAL_ENABLE=0 selects firmware default
        # charge-pump settings using VCCA_SEL. The zero placeholders in the
        # export are not owned tuning values; silicon reports its defaults.
        # Preserve those fields, require GLOBAL_ENABLE=0, and still verify
        # every XTAL frequency, feedback-divider, doubler and VCCA bit.
        masks.update(enumerate((0x80,0,0,0,0,0,0,0),0xc19c))
    masks.update({base+0x37:0x7f for base in DPLL_BASES})
    masks.update({0xc83d+8*i:3 for i in range(8)})  # DPLL_WR_FREQ upper six bits reserved.
    masks[0xc5d4]=7
    masks[0xc168]=1
    masks[0xc169]=1
    for a,n in preserve:ends.update((a,a+n))
    chunks=[]
    for address,data in bursts:
        cuts=[address]+sorted(x for x in ends if address<x<address+len(data))+[address+len(data)]
        for a,b in zip(cuts,cuts[1:]):chunks.append((a,data[a-address:b-address]))
    first=[(a,bytes(image[a+i] for i in range(n))) for a,n in critical]
    rest=[(a,d) for a,d in chunks if not any(c<=a<c+n for c,n in critical)]
    return [Register(hex(a),a,d,bytes(masks.get(a+i,255) for i in range(len(d)))) for a,d in first+rest]


class Device:
    def __init__(self, bus, address):
        from smbus2 import SMBus, i2c_msg
        assert not (Path('/sys/bus/i2c/devices')/f'{bus}-{address:04x}'/'driver').exists(), 'ClockMatrix is owned by a kernel driver; do not force access'
        self.bus, self.address, self.msg = SMBus(bus), address, i2c_msg
        self.saved_page = self._read(0xfc,4)

    def _read(self, offset, count):
        value = self.msg.read(self.address,count)
        self.bus.i2c_rdwr(self.msg.write(self.address,[offset]),value)
        return bytes(value)

    def _page(self, address):
        self.bus.i2c_rdwr(self.msg.write(self.address,[0xfc,0,address >> 8,0x10,0x20]))

    def read(self, address, count):
        assert address >> 8 == (address+count-1) >> 8
        self._page(address)
        return self._read(address & 255,count)

    def write(self, address, data):
        assert address >> 8 == (address+len(data)-1) >> 8
        self._page(address)
        self.bus.i2c_rdwr(self.msg.write(self.address,bytes([address & 255])+data))

    def close(self):
        self.bus.i2c_rdwr(self.msg.write(self.address,b'\xfc'+self.saved_page))
        self.bus.close()


def configure(device, config, apply=False, sleep=time.sleep):
    firmware=device.read(0xc024,3);product=int.from_bytes(device.read(0xc032,2),'little')
    assert firmware == bytes.fromhex('090807') and product == 0x4001, 'requires 8A34001 firmware 4.8.7'
    registers=configuration(config)
    # Read every precondition before a configuration write. Page selection is
    # the only write involved in reads; vendor reserved values are not applied.
    prechecks={hex(a):device.read(a,n).hex() for a,n in
               ((0x81fa,1),(0xc018,6),(0xc036,3),(0xc03a,1),(0xc03e,1))}
    boot=bytes.fromhex(prechecks['0xc018'])
    otp=bytes.fromhex(prechecks['0xc036'])
    passed=(int(prechecks['0x81fa'],16)==config['hardware_revision']
            and int.from_bytes(boot[:4],'little') in (0,0x1000000)
            and int.from_bytes(boot[4:],'little') in (0,0x8000)
            and all(x in (0,1) for x in otp[1:])
            and int(prechecks['0xc03a'],16) in (0,1)
            and int(prechecks['0xc03e'],16) & 7 == 1)
    reserved={a:device.read(a,n) for a,n in
              RESERVED}
    assert all(not m for r in registers for i,m in enumerate(r.mask)
               if any(a<=r.address+i<a+len(v) for a,v in reserved.items()))
    before={r.address:device.read(r.address,len(r.data)) for r in registers}
    report={'firmware':'4.8.7','product':product,'volatile_writes':apply,
            'prechecks':prechecks,'prechecks_passed':passed,'profile':config['profile'],
            'profile_sha256':config['profile_sha256'],
            'reserved_before':{hex(a):v.hex() for a,v in reserved.items()},
            'physical_frequency_measured':False,'readback':{},'configuration_verified':False}
    if apply:assert passed, 'ClockMatrix precheck mismatch; no configuration writes: '+json.dumps(report)
    for reg in registers:
        expected=bytes((a & ~m)|(b & m) for a,b,m in zip(before[reg.address],reg.data,reg.mask))
        if apply and any(reg.mask):
            device.write(reg.address,expected)
            sleep(.0002)  # FW4.8.7: at least 200 us after a trigger write.
        actual=device.read(reg.address,len(reg.data))
        report['readback'][reg.name]={'address':hex(reg.address),'bytes':actual.hex(),'expected':expected.hex()}
        if apply:assert all((a & m)==(b & m) for a,b,m in zip(actual,expected,reg.mask)), 'ClockMatrix readback mismatch: '+reg.name+' '+json.dumps(report)
        if reg.address==0xc5b8 and apply:
            # Complete XO/APLL/SYS_DPLL in order before checking lock. C168
            # clears history; it is NOT a documented recalibration trigger.
            sleep(1)
            device.write(0xc168,bytes([device.read(0xc168,1)[0] | 1]))
            sleep(.0002)
            status=device.read(0xc05d,1)[0]
            assert status==0, 'System APLL did not lock after one settle/clear check; STOP, no retry: '+hex(status)+' '+json.dumps(report)
    # Compare every owned field again after all trigger writes; firmware may
    # normalize a configuration asynchronously. Never claim success from ACKs.
    matches=True
    for reg in registers:
        actual=device.read(reg.address,len(reg.data))
        report['readback'][reg.name]['final']=actual.hex()
        matches &= all((a & m)==(b & m) for a,b,m in zip(actual,reg.data,reg.mask))
    report['reserved_after']={hex(a):device.read(a,len(v)).hex() for a,v in reserved.items()}
    report['reserved_preserved']=report['reserved_after']==report['reserved_before']
    if apply:assert report['reserved_preserved'], 'ClockMatrix RESERVED changed; STOP: '+json.dumps(report)
    apll=device.read(0xc05d,1)[0]
    report.update(system_apll_live_loss_of_lock=bool(apll & 1),system_apll_raw=apll,
                  q11_expected_hz=str(config['gt_reference_hz']),
                  configuration_verified=bool(passed and matches and apll==0 and report['reserved_preserved']))
    channel=6 if device.read(0xca13,1)[0] & 1 else 7
    fod=device.read(0xc79c if channel==6 else 0xc7d8,8)
    divider=int.from_bytes(device.read(0xcad0,4),'little')
    pad=device.read(0xcad8,1)[0] & 7
    q3_fod=device.read(0xc658,8)
    q3_div=int.from_bytes(device.read(0xca44,4),'little')
    q3_m=int.from_bytes(q3_fod[:6],'little')
    q3_n=int.from_bytes(q3_fod[6:],'little') or 1
    report['q3_readback_hz']=str(Fraction(q3_m,q3_n*q3_div)) if q3_m and q3_div and device.read(0xca4c,1)[0]&7==1 else None
    report.update(q11_fod_channel=channel,q11_pad_mode=pad,
                  dco=config['dco'], q3_nominal_hz=config['dco']['fod_hz']//config['dco']['divider'])
    numerator=int.from_bytes(fod[:6],'little');denominator=int.from_bytes(fod[6:],'little') or 1
    report['q11_readback_hz']=str(Fraction(numerator,denominator*divider)) if numerator and divider and pad==1 else None
    if apply:assert report['configuration_verified'], 'ClockMatrix final verification failed: '+json.dumps(report)
    return report


def _parse_evk_firmware(raw):
    assert len(raw) == 3
    if raw == bytes.fromhex('090807'):
        return '4.8.7'
    major = raw[0] >> 1
    assert major == 5, f'requires 8A34001 firmware 4.8.7 or 5.x (got {raw.hex()})'
    return f'{major}.{raw[1]}.{raw[2]}'


def _apply_raw_profile(device, profile_path, dco, apply, sleep):
    """Apply an explicit user-supplied Timing Commander profile + DCO override."""
    source = Path(profile_path).read_bytes()
    page = None
    bursts = []
    for line in source.decode().splitlines():
        if not line.strip() or line.startswith('#'):
            continue
        m = re.fullmatch(r'Size: 0x([0-9A-Fa-f]+), Offset: ([0-9A-Fa-f]+), Data: 0x([0-9A-Fa-f]+)', line)
        assert m, 'malformed ClockMatrix profile row'
        n, offset = int(m[1], 16), int(m[2], 16)
        data = bytes.fromhex(m[3])
        assert len(data) == n and offset + n <= 256
        if offset == 0xfc:
            assert n == 4 and data[0] == 0 and data[2:] == b'\x10\x20'
            page = data[1]
            continue
        assert page is not None
        address = page * 256 + offset
        assert 0xc160 <= address and address + n <= 0xcf6e, 'unexpected profile write range'
        # Refuse EEPROM / OTP / reset / serial-mode writes.
        assert not (address < 0xcf6e and address + n > 0xcf68), 'profile attempts reset/EEPROM write'
        bursts.append((address, data))
    if apply:
        for address, data in bursts:
            device.write(address, data)
            sleep(.0002)
        sleep(1.0)
        device.write(0xc168, bytes([device.read(0xc168, 1)[0] | 1]))
        sleep(.0002)
    return {'profile_path': str(profile_path), 'profile_sha256': hashlib.sha256(source).hexdigest(), 'bursts': len(bursts)}


def configure_evk(device, config, apply=False, sleep=time.sleep):
    """Arm an external 8A34001-EVK for DCO Write-Frequency control without touching EEPROM/XO.

    Supports FW 4.8.7 (09 08 07) and FW 5.x ((0xc024 >> 1) == 5). In default
    `evk_dco` mode, preserves the EVK's on-board XO/APLL/EEPROM setup, verifies
    product ID 0x4001 and system APLL lock, programs DPLL Write-Frequency mode
    (0x10), zeroes DPLL_WR_FREQ, and reads back Q3 FOD/divider state. When an
    explicit `profile` path is configured, applies that volatile profile first.
    """
    firmware_raw = device.read(0xc024, 3)
    firmware = _parse_evk_firmware(firmware_raw)
    product = int.from_bytes(device.read(0xc032, 2), 'little')
    assert product == 0x4001, f'requires Renesas 8A34001 (0x4001), got {product:#06x}'
    hw_rev = device.read(0x81fa, 1)[0]
    dco = config['dco']
    dpll = int(dco['dpll'])
    assert 0 <= dpll < len(DPLL_BASES), f'invalid DPLL index {dpll}'
    assert 0 < int(dco['max_adj_ppb']) <= 50000
    profile_info = None
    if config.get('profile'):
        profile_info = _apply_raw_profile(device, config['profile'], dco, apply, sleep)
    apll_before = device.read(0xc05d, 1)[0]
    mode_addr = DPLL_BASES[dpll] + 0x37
    freq_addr = 0xc838 + 8 * dpll
    mode_before = device.read(mode_addr, 1)[0]
    freq_before = device.read(freq_addr, 6)
    mode_expected = (mode_before & ~0x3f) | 0x10
    freq_expected = bytes(5) + bytes([freq_before[5] & 0xfc])
    if apply:
        assert apll_before == 0, f'8A34001-EVK system APLL not locked before DCO arm: {apll_before:#04x}'
        device.write(mode_addr, bytes([mode_expected]))
        sleep(.0002)
        device.write(freq_addr, freq_expected)
        sleep(.0002)
    mode_after = device.read(mode_addr, 1)[0]
    freq_after = device.read(freq_addr, 6)
    apll_after = device.read(0xc05d, 1)[0]
    q3_fod = device.read(0xc658, 8)
    q3_div = int.from_bytes(device.read(0xca44, 4), 'little')
    q3_m = int.from_bytes(q3_fod[:6], 'little')
    q3_n = int.from_bytes(q3_fod[6:], 'little') or 1
    q3_pad = device.read(0xca4c, 1)[0] & 7
    q3_hz = str(Fraction(q3_m, q3_n * q3_div)) if q3_m and q3_div and q3_pad == 1 else None
    mode_ok = (mode_after & 0x3f) == 0x10
    freq_ok = (freq_after[:5] == bytes(5)) and ((freq_after[5] & 3) == 0)
    verified = bool(product == 0x4001 and apll_after == 0 and mode_ok and freq_ok)
    report = {
        'mode': 'profile' if profile_info else config.get('mode', 'evk_dco'),
        'firmware': firmware,
        'firmware_raw': firmware_raw.hex(),
        'product': product,
        'hardware_revision': hw_rev,
        'volatile_writes': apply,
        'system_apll_raw': apll_after,
        'system_apll_live_loss_of_lock': bool(apll_after & 1),
        'dpll_mode_addr': hex(mode_addr),
        'dpll_mode_before': hex(mode_before),
        'dpll_mode_after': hex(mode_after),
        'dpll_wr_freq_addr': hex(freq_addr),
        'dpll_wr_freq_after': freq_after.hex(),
        'q3_pad_mode': q3_pad,
        'q3_readback_hz': q3_hz,
        'q3_nominal_hz': dco['fod_hz'] // dco['divider'],
        'dco': dict(dco),
        'configuration_verified': verified,
    }
    if profile_info is not None:
        report['profile'] = profile_info
    if apply:
        assert verified, '8A34001-EVK DCO arm verification failed: ' + json.dumps(report)
    return report

