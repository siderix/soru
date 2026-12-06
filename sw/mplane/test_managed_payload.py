# SPDX-License-Identifier: GPL-3.0-or-later
# Copyright (c) 2026 SORU Contributors @ UCSD
"""The YANG capability and writable MTU use one bound below raw DMA capacity."""
import json
from pathlib import Path
from types import SimpleNamespace
from unittest.mock import patch
import pytest
import ru_mplane as ru


def test_advertisement_and_configuration_share_managed_bound():
    config=json.loads((Path(__file__).resolve().parent.parent/'ru/ru_config.json').read_text())
    deployment=dict(network_interface='test0',port_mac='00:00:00:00:00:00')
    def refuse(*args):raise ValueError(args[2])
    for capacity in (1500,8154,9000,9198):
        limits=dict(max_ethernet_payload=capacity)
        bound=min(capacity,9000)
        with patch.object(ru,'kernel_port',return_value=None):
            interface=ru.interfaces(deployment,limits,'fixture')['if:interfaces']['if:interface'][0]
        assert interface['o-ran-int:maximum-ethernet-payload-size']==bound
        owner=SimpleNamespace(config=config,deployment=deployment,limits=limits,
                              validate_system_created=lambda *_:None,refuse=refuse)
        ru.RuDatastore.validate(owner,None,{ru.I:{'interface':[dict(name='test0',**{'l2-mtu':bound+14})]}})
        with pytest.raises(ValueError,match='maximum-ethernet-payload-size'):
            ru.RuDatastore.validate(owner,None,{ru.I:{'interface':[dict(name='test0',**{'l2-mtu':bound+15})]}})
        assert limits['max_ethernet_payload']==capacity
