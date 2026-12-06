# SPDX-License-Identifier: GPL-3.0-or-later
# Copyright (c) 2026 SORU Contributors @ UCSD
"""Discovery, strict error refusal and native-entry syntax without hardware."""
import sys
from pathlib import Path
from tempfile import TemporaryDirectory
import unittest
sys.path[:0] = [str(Path(__file__).resolve().parent), str(Path(__file__).resolve().parents[1]/'ru/test')]
from check_ru_stats import check, ERRORS, TRAFFIC
from run_orin import connectx_interfaces, choose_interface, set_rt_runtime, restore_rt_runtime

class BringupTest(unittest.TestCase):
    def test_rt_runtime_journal_and_restore(self):
        with TemporaryDirectory() as d:
            p=Path(d)/'runtime';p.write_text('950000\n');state={};snapshots=[]
            set_rt_runtime(state,lambda:snapshots.append((p.read_text(),dict(state))),p)
            self.assertEqual(snapshots[0][0],'950000\n')
            self.assertEqual(snapshots[0][1]['before'],'950000')
            self.assertEqual(p.read_text(),'-1\n')
            self.assertTrue(restore_rt_runtime(state))
            self.assertEqual(p.read_text(),'950000\n')

    def test_rt_runtime_does_not_overwrite_an_external_change(self):
        with TemporaryDirectory() as d:
            p=Path(d)/'runtime';p.write_text('950000\n');state={}
            set_rt_runtime(state,lambda:None,p)
            p.write_text('800000\n')
            self.assertFalse(restore_rt_runtime(state))
            self.assertEqual(p.read_text(),'800000\n')
            self.assertIn('externally',state['restore_error'])

    def test_rt_runtime_unavailable_is_not_success(self):
        with TemporaryDirectory() as d:
            state={}
            with self.assertRaises(OSError):set_rt_runtime(state,lambda:None,Path(d)/'missing')
            self.assertTrue(restore_rt_runtime(state))

    def test_no_guess_when_multiple_connectx_interfaces(self):
        self.assertEqual(choose_interface(['cx0'],None),'cx0')
        self.assertEqual(choose_interface(['cx0','cx1'],'cx1'),'cx1')
        with self.assertRaises(AssertionError):choose_interface(['cx0','cx1'],None)
        with self.assertRaises(AssertionError):choose_interface(['cx0'],'eth0')

    def test_sysfs_driver_discovery(self):
        with TemporaryDirectory() as d:
            root=Path(d);net=root/'net';net.mkdir()
            for name,driver in [('cx0','mlx5_core'),('eth0','igc'),('vf0','mlx5_core')]:
                dev=root/(name+'-pci');dev.mkdir();drv=root/driver;drv.mkdir(exist_ok=True)
                (dev/'driver').symlink_to(drv);(net/name).mkdir();(net/name/'device').symlink_to(dev)
                if name=='vf0':(dev/'physfn').touch()
            self.assertEqual(connectx_interfaces(net),['cx0'])

    def test_zero_errors_and_real_uplink_are_required(self):
        base=dict.fromkeys(ERRORS+TRAFFIC,0)
        good={**base,**dict.fromkeys(TRAFFIC,10),'ul_uplane_sent':3,'datapath_miss':0}
        check(good,require_uplink=True)
        for field in ERRORS:
            with self.subTest(field=field),self.assertRaises(AssertionError):check({**good,field:1})
        with self.assertRaises(AssertionError):check({**good,'ul_uplane_sent':0},require_uplink=True)
        with self.assertRaises(AssertionError):check({**good,'datapath_miss':1},require_uplink=True)
        with self.assertRaises(AssertionError):check(good,{**base,'uplane_dl':20})
        with self.assertRaises(KeyError):check({})
