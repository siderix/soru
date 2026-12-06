# SPDX-License-Identifier: GPL-3.0-or-later
# Copyright (c) 2026 SORU Contributors @ UCSD
"""Activation receipts use the production RU reader of the configured class list."""
import json
import unittest
from types import SimpleNamespace

import ru_mplane as ru
import oran_config as oc


def local_names(value):
    if isinstance(value, dict):
        return {key.split(':')[-1]: local_names(child) for key, child in value.items()}
    if isinstance(value, list):
        return [local_names(child) for child in value]
    return value


class ActivationClockClasses(unittest.TestCase):
    def test_receipt_records_effective_membership(self):
        config = json.loads((oc.RU / 'ru_config.json').read_text())
        deployment = json.loads((oc.RU / 'ru_deployment.json').read_text())
        gnb, _ = oc.generate(config, deployment)
        capability = {'if:interfaces': {'if:interface': [{'if:name': deployment['network_interface'],
            'if:type': 'ethernetCsmacd', 'if:phys-address': deployment['port_mac']}]}}
        generated = oc.running_config(capability, gnb, oc.DEFAULT_TRANSPORT)
        data = {root: local_names(generated[source]) for root, source in (
            (ru.I, 'if:interfaces'), (ru.U, 'o-ran-uplane-conf:user-plane-configuration'),
            (ru.P, 'o-ran-elements:processing-elements'))}
        for classes, expected in ((None, [7, 6]), ([248], [248]), ([6, 7, 248], [248, 7, 6])):
            data[ru.S] = {'ptp-config': {} if classes is None else {
                'accepted-clock-classes': [{'clock-classes': v} for v in classes]}}
            receipt = ru.RuDatastore.activation(SimpleNamespace(config=config, deployment=deployment), data)
            self.assertEqual(receipt['accepted_clock_classes'], expected)


if __name__ == '__main__':
    unittest.main()
