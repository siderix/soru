# SPDX-License-Identifier: GPL-3.0-or-later
# Copyright (c) 2026 SORU Contributors @ UCSD
"""Timing attribution must distinguish pre-egress lateness and transport delay."""
import copy
import csv
from pathlib import Path
import struct
from tempfile import TemporaryDirectory
import unittest
from ofh_trace import correlate
from rt_qualify import affinity, cpus


class TraceTest(unittest.TestCase):
    def test_late_attribution_and_unmatched_frames(self):
        with TemporaryDirectory() as directory:
            root=Path(directory)
            fields=['index','gps_ns','unix_ns','nominal_ns','plane','position']
            def write(side, stamps, positions):
                with (root/(side+'.ofh')).open('wb') as f, (root/(side+'.csv')).open('w') as c:
                    f.write(b'SIDERIX-OFH1'); w=csv.writer(c);w.writerow(fields)
                    for i,(stamp,pos) in enumerate(zip(stamps,positions)):
                        frame=bytes([i])*64
                        f.write(struct.pack('<IQ',len(frame),stamp)+frame)
                        w.writerow([i,stamp,stamp,1000000,'up_dl',pos])
            write('tx',[850000,950000],['on_time','late'])
            write('rx',[990000,991000],['late','late'])
            g={'ru_ofh':{'t1a_min_up':80}}
            stats={side:{'interval_complete':True,'count_limit_reached':False,'kernel_drops':0,
                        'started_unix_ns':0,'finished_unix_ns':2000000} for side in ('du','ru')}
            interval={'started_unix_ns':1,'finished_unix_ns':1999999}
            args=[root/'tx.ofh',root/'rx.ofh',root/'tx.csv',root/'rx.csv',g,stats,interval]
            r=correlate(*args)
            self.assertTrue(r['complete'])
            self.assertFalse(r['zero_window_errors'])
            self.assertEqual(r['arrival_windows'],{'late':2})
            self.assertEqual(r['late_attribution'],{'already_late_at_du_stack_egress':1,'late_after_du_stack_egress':1})
            self.assertEqual(r['delay_ns']['max'],140000)
            write('rx',[990000],['late'])
            self.assertFalse(correlate(*args)['complete'])
            write('rx',[860000,960000],['on_time','on_time'])
            self.assertTrue(correlate(*args)['zero_window_errors'])
            write('rx',[860000,960000],['on_time','early'])
            self.assertFalse(correlate(*args)['zero_window_errors'])
            write('rx',[860000,960000],['on_time','on_time'])
            for field,value in (('count_limit_reached',True),('interval_complete',False),('kernel_drops',1),
                                ('started_unix_ns',2),('finished_unix_ns',1999998)):
                with self.subTest(field=field):
                    previous=stats['du'][field];stats['du'][field]=value
                    self.assertFalse(correlate(*args)['complete'])
                    stats['du'][field]=previous
            self.assertFalse(correlate(*args[:-2],{},interval)['complete'])

    def test_affinity_changes_no_radio_contract(self):
        config={'ru_ofh':{'t1a_min_up':80,'cells':[{'vlan_tag_up':5}]},'cell_cfg':{'pci':1}}
        old=copy.deepcopy(config)
        affinity(config,cpus('4-7,9'),True)
        self.assertEqual(config['ru_ofh'],old['ru_ofh'])
        self.assertEqual(config['cell_cfg'],old['cell_cfg'])
        self.assertEqual(config['expert_execution']['affinities']['ofh']['timing_cpu'],'4')
        self.assertEqual(config['expert_execution']['threads']['main_pool']['nof_threads'],2)
        with self.assertRaises(AssertionError):affinity({},[1,2,3])
