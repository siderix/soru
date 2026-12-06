# SPDX-License-Identifier: GPL-3.0-or-later
# Copyright (c) 2026 SORU Contributors @ UCSD
"""Reachability comes from the HWH, independently of the AXI address width."""
from pathlib import Path
from tempfile import TemporaryDirectory
from types import SimpleNamespace
import unittest
import xml.etree.ElementTree as ET
from oru_network import dma_memory_range, device_tree
from test_oru_network import overlay, HARDWARE, DEPLOYMENT


class DmaRangeTests(unittest.TestCase):
    def test_memory_map_limits_all_masters_and_preserves_bus_width(self):
        source=overlay()
        self.assertEqual(dma_memory_range(source,'oru_dma'),(0,0x80000000))
        dts=device_tree(source,HARDWARE,DEPLOYMENT)
        self.assertIn('dma-ranges = <0x0 0x0 0x0 0x0 0x0 0x80000000>;',dts)
        self.assertIn('xlnx,addrwidth = <64>;',dts)
        # A different authored aperture changes the allocation range, not width.
        tree=ET.parse(Path(source.bitfile_name).with_suffix('.hwh'))
        for entry in tree.findall('MODULES/MODULE/MEMORYMAP/MEMRANGE'):entry.set('HIGHVALUE','0x3fffffff')
        tree.write(Path(source.bitfile_name).with_suffix('.hwh'))
        self.assertEqual(dma_memory_range(source,'oru_dma'),(0,0x40000000))

    def test_mismatched_missing_ambiguous_or_non_memory_maps_refuse(self):
        for change in ('different','missing','duplicate','register','nonzero','nonpower'):
            with self.subTest(change=change):
                source=overlay();path=Path(source.bitfile_name).with_suffix('.hwh');tree=ET.parse(path)
                memory=tree.find('MODULES/MODULE/MEMORYMAP');entry=memory[1]
                if change=='different':entry.set('HIGHVALUE','0xffffffff')
                elif change=='missing':memory.remove(entry)
                elif change=='duplicate':ET.SubElement(memory,'MEMRANGE',entry.attrib)
                elif change=='register':entry.set('MEMTYPE','REGISTER')
                elif change=='nonzero':entry.set('BASEVALUE','0x1000')
                else:entry.set('HIGHVALUE','0x7ffffff0')
                tree.write(path)
                with self.assertRaises(RuntimeError):dma_memory_range(source,'oru_dma')
