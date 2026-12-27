---
name: ran-kpi-analysis
description: Analyse RAN PM/KPI data for LTE/5G: accessibility, retainability, mobility, throughput, PRB and worst-cell ranking. Use for KPI reports, degradation investigation, pre/post change comparison and busy-hour analysis.
---

# RAN KPI Analysis

## Safety rules (all RAN work)
- Read-only by default. Never push config, reset a cell/site, or close a ticket without explicit human approval for that exact action, scope and window.
- State blast radius first: sites/cells/users affected, and what happens if the change is wrong.
- No secrets, credentials, subscriber data, or customer-identifying data in code, prompts, logs or commits. Use environment variables / secret store references only.
- Separate evidence from inference. Label every finding: Observed / Calculated / Inferred / Unknown.
- If data is missing, stale or contradictory, say so and stop that branch. Do not fill gaps with plausible numbers.

## Workflow
1. Confirm scope: RAT, vendor, market/cluster, cells, period, timezone, aggregation (15-min/hourly/daily), busy-hour definition.
2. Validate data before analysis: missing intervals, counter resets, zero denominators, renamed cells, new/decommissioned sites, software upgrades in period.
3. Compute KPIs from raw counters where possible; never average percentages. Weight by attempts/volume.
4. Compare like-for-like: same weekday/hour baseline, pre vs post, cluster vs market, cell vs neighbours.
5. Rank worst cells by impact = degradation x traffic volume, not by percentage alone.
6. Correlate with alarms, config changes, transport, power and traffic surge before blaming RF.

## KPI families
- Accessibility: RRC setup, E-RAB / PDU session setup, admission rejects by cause
- Retainability: drop rate by cause (radio, transport, core, handover)
- Mobility: intra/inter-frequency, inter-RAT HO success and failure causes
- Integrity: DL/UL throughput per user and per PRB, latency, BLER, MCS, CQI/RSRQ/SINR distribution
- Capacity: PRB utilisation, active users, control-channel load, licence/feature limits
- Availability: cell availability, outage minutes weighted by traffic

## Output format
Verdict first (healthy / degraded / inconclusive), then: scope and data quality, top impacted cells with numbers, likely cause with evidence, what would disprove it, recommended next check. Include formulas and denominators used.
## Guardrails
Do not claim a KPI improved if traffic mix, cell count or counter definition changed. Flag small-sample cells. Show absolute attempts beside every rate.
