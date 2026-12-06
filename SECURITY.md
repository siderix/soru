# Security & RF Operational Policy

## Reporting a Vulnerability

Please report security issues responsibly via GitHub Security Advisories at <https://github.com/siderix/soru/security/advisories> or by emailing the maintainers listed in [CITATION.cff](CITATION.cff). Include reproduction steps and affected commit/file paths rather than filing a public issue with exploit details.

## Deployment Security Checklist

- **Default M-Plane Credentials:** The reference deployment includes a bootstrap NETCONF/SSH account (`oranuser` / `o-ran-password`) strictly for isolated laboratory bring-up. Provision a dedicated `sudo`-group account with a strong password via `o-ran-usermgmt` before exposing TCP port `830` on any shared network (see [sw/mplane/INSTALL.md](sw/mplane/INSTALL.md)).
- **Network Isolation:** Keep SSH management and 5G Core N2/N3 interfaces strictly separated from the Layer-2 VLAN-5 25GbE Open Fronthaul link.
- **SIM Credentials:** Reference `sw/ru/ru_deployment*.json` files leave `subscriber.k` and `subscriber.opc` as `null`. Keep real test USIM credentials in private deployment files outside Git.
- **SFTP Host-Key Pinning:** File-management transfers (`o-ran-file-management`) require explicit SSH host-key pins; never disable key verification.

## RF Spectrum Compliance

Default carrier profiles target 3GPP Band `n48` / `n78` (`3550–3700 MHz`), which is regulated/licensed spectrum in most jurisdictions. Always operate over conducted coaxial links with appropriate attenuation, inside an RF-shielded enclosure, or under a valid experimental/spectrum authorization. Verify TDD T/R switch fail-safe defaults (`radio_tdd_switch`: RX mode on reset/disarm) before connecting external power amplifiers.
