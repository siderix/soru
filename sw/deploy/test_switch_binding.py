# SPDX-License-Identifier: GPL-3.0-or-later
# Copyright (c) 2026 SORU Contributors @ UCSD
import sys,unittest
from pathlib import Path
from types import SimpleNamespace
from unittest.mock import MagicMock,patch
sys.path.insert(0,str(Path(__file__).resolve().parent))
from tx_switch import Switch
class BindingTest(unittest.TestCase):
 def test_real_ip_is_used_even_when_a_hierarchy_shadows_it(self):
  descriptor={'type':'xilinx.com:module_ref:radio_tdd_switch:1.0','phys_addr':0,'addr_range':65536}
  hw={'block':'radio_tdd_switch','period_clocks':1228800,'antennas':2,'windows':1}
  class Overlay:
   ip_dict={'radio_tdd_switch':descriptor}
   @property
   def radio_tdd_switch(self):raise AssertionError('shadow hierarchy accessed')
  regs=MagicMock();regs.read.side_effect=[0x54585333,1228800];api=SimpleNamespace(DefaultIP=MagicMock(return_value=regs))
  with patch.dict(sys.modules,{'pynq':api}):switch=Switch.from_overlay(Overlay(),hw)
  api.DefaultIP.assert_called_once_with(descriptor);self.assertIs(switch.registers,regs)
 def test_missing_register_ip_does_not_fall_back_to_hierarchy(self):
  with patch.dict(sys.modules,{'pynq':SimpleNamespace(DefaultIP=MagicMock())}):
   with self.assertRaises(KeyError):Switch.from_overlay(SimpleNamespace(ip_dict={}),{'block':'radio_tdd_switch'})
 def test_wrong_type_or_short_register_span_is_refused(self):
  hw={'block':'switch','period_clocks':100,'antennas':2,'windows':1}
  with patch.dict(sys.modules,{'pynq':SimpleNamespace(DefaultIP=MagicMock())}):
   for descriptor in ({'type':'xilinx.com:ip:axi_gpio:2.0','addr_range':65536},
                      {'type':'xilinx.com:module_ref:radio_tdd_switch:1.0','addr_range':32}):
    with self.assertRaises(AssertionError):Switch.from_overlay(SimpleNamespace(ip_dict={'switch':descriptor}),hw)
if __name__=='__main__':unittest.main()
