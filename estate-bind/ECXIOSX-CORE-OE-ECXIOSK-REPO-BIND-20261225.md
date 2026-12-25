# ECXIOSX CORE OE — ecxiosk repo bind — 20261225

Repo: https://github.com/energycapitalx0/ecxiosk
Plane: PRODUCTIZATION-ECXIOSX-ECXIBOT-CORE-OE-ECXIOSK-REPO-WIRE-20261225
Floor: /opt/data/ECXIOSX-ECXIBOT-CORE-OE-ECXIOSK-REPO-WIRE-20261225

## Role
**ecxiosk** = operator kiosk tools substrate (Kali-on-Linux install scripts).
**ecxiosx** = Daylight OS substrate (sibling).
Both bind the same CORE OE stacks on BIGBRO.

## CORE stacks (required)
| Stack | Role | Boot |
|-------|------|------|
| traefik | edge_ingress_tls | 10 |
| authentik-lqhe | identity_sso | 20 |
| globexdata-appstack | content_cms | 30 |
| perplexica-xlet | research_rag_ui | 40 |

## Additive paths in ecxiosk
- `estate-bind/ECXIOSX-CORE-OE-ECXIOSK-*`
- `oe/core/` · `oe/compose/` · `oe/stages/S7c-*`
- `scripts/ecxiosk-core-oe-ensure.sh` · `scripts/ecxiosk-core-oe-verify.py`
- `tests/test_ecxiosk_core_oe_wire.py`

Upstream `setup.sh` / `ubuntu.sh` / `arch.sh` / `kalitools.txt` **not** modified.

## ECXIBOT
Runtime depends on the same four CORE stacks; kiosk plane is tooling substrate only.

POWERED BY ECXI · MANAGED BY ENERGY CAPITAL LLC
