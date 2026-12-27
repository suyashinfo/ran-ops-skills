---
name: ran-alarm-correlation
description: Correlate RAN fault-management alarms, suppress storms, find parent/root alarms and prioritise NOC tickets. Use for alarm floods, site-down triage, flapping alarms and fault prioritisation.
---

# RAN Alarm Correlation

## Safety rules (all RAN work)
- Read-only by default. Never push config, reset a cell/site, or close a ticket without explicit human approval for that exact action, scope and window.
- State blast radius first: sites/cells/users affected, and what happens if the change is wrong.
- No secrets, credentials, subscriber data, or customer-identifying data in code, prompts, logs or commits. Use environment variables / secret store references only.
- Separate evidence from inference. Label every finding: Observed / Calculated / Inferred / Unknown.
- If data is missing, stale or contradictory, say so and stop that branch. Do not fill gaps with plausible numbers.

## Workflow
1. Normalise: site, cell, MO, vendor alarm ID/text, severity, first/last seen, count, clear time, timezone.
2. Group by site and by shared dependency: power, transport/backhaul, controller/DU/CU, core link, timing/sync, software.
3. Identify parent alarm: earliest credible cause that explains children (e.g. transport down -> cell unavailable -> KPI collapse).
4. Suppress duplicates, flapping (rapid raise/clear cycles) and consequential alarms; keep counts visible, never delete evidence.
5. Prioritise by service impact: traffic lost, users affected, VIP/enterprise site, duration, redundancy remaining, not severity label alone.
6. Recommend: dispatch / remote reset candidate / transport team / power team / watch, with reason. Reset only with human approval.

## Correlation patterns
- Many cells, one site: power, transport, baseband, timing
- Many sites, one area: transport aggregation, core, weather/power grid, software push
- One cell only: radio unit, antenna/feeder, interference, config, licence
- Alarm + KPI degradation, no outage: interference, capacity, parameter change, neighbour issue

## Output format
Incident summary in 3 lines, parent alarm, child alarm count suppressed and why, impacted sites/cells/traffic, first-seen timeline, next owner and next action, escalation trigger.
