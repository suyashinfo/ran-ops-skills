# RAN Ops Skills Pack for Claude

Eight domain skills for building and operating wireless RAN network-operations software and automation tools with Claude Code (also usable in Codex, Cursor and other SKILL.md agents).

## Skills
| Skill | Use it for |
|---|---|
| ran-kpi-analysis | PM/KPI analysis, worst cells, pre/post comparison |
| ran-alarm-correlation | Alarm storms, parent alarm, NOC prioritisation |
| cm-dump-audit | RAML / ENM / CM dump parsing and golden-config audit |
| neighbour-rf-audit | Neighbour, PCI collision/confusion, mobility audit |
| config-change-safety | MOP, blast radius, rollback, approval gates |
| noc-rca | Incident triage, timeline, root-cause analysis |
| oss-api-integration | OSS/NMS APIs, PM/FM/CM ingestion design and build |
| siteops-workflow | Site registry, readiness/BOM/SLA/invoice gates, field QA |

## Install
Claude Code, personal (all projects):
- macOS/Linux: `./install.sh`
- Windows PowerShell: `./install.ps1`
- Manual: copy each folder under `skills/` into `~/.claude/skills/`

Project-only (share with a team via git): copy `skills/` into `<project>/.claude/skills/`.

## Companion installs (separate, recommended)
- Engineering discipline: `/plugin install superpowers@claude-plugins-official` (obra/superpowers)
- Official skills (skill-creator, mcp-builder, webapp-testing, xlsx, pdf, docx): https://github.com/anthropics/skills
- Reference systems: NetBox (source of truth), Nornir/Netmiko/NAPALM (transport automation), O-RAN SC (RIC/SMO/xApps), Grafana/Prometheus/Loki (observability)

## Safety
Read-only by default. No skill in this pack authorises pushing configuration, resetting sites/cells or closing tickets. Every live-network action needs explicit human approval for that exact scope and window. Keep secrets and subscriber/customer data out of skills, code and logs.

## Customise
Edit the SKILL.md files with your vendor releases, KPI formulas, alarm severities, golden-config rules and report formats. That local detail is what makes these skills valuable. Keep customer-identifying detail in a private copy, not a public repo.

## Licence
MIT. Use, adapt and share.
