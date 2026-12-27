---
name: noc-rca
description: Run NOC incident triage and root-cause analysis for RAN outages and degradations: timeline, evidence, impact and corrective actions. Use for major incidents, repeat faults and post-incident reviews.
---

# NOC Triage and RCA

## Safety rules (all RAN work)
- Read-only by default. Never push config, reset a cell/site, or close a ticket without explicit human approval for that exact action, scope and window.
- State blast radius first: sites/cells/users affected, and what happens if the change is wrong.
- No secrets, credentials, subscriber data, or customer-identifying data in code, prompts, logs or commits. Use environment variables / secret store references only.
- Separate evidence from inference. Label every finding: Observed / Calculated / Inferred / Unknown.
- If data is missing, stale or contradictory, say so and stop that branch. Do not fill gaps with plausible numbers.

## Triage (first response)
1. What is impacted, since when, how many sites/cells/users, is it growing?
2. Parent alarm and dependency check: power, transport, core, timing, software/config change in last 24h.
3. Assign owner and next update time. State what is known, unknown and being checked.

## RCA workflow
1. Build a minute-level timeline from alarms, KPIs, tickets, changes and field reports. One timezone, stated.
2. Test hypotheses against evidence; keep a list of ruled-out causes with the evidence that ruled them out.
3. Separate root cause, contributing factors and detection/response gaps.
4. Corrective actions: owner, due date, verification method. Distinguish fix, workaround and monitoring improvement.
5. Repeat-fault check: same site/cause in prior incidents.

## Output format
Impact, timeline, root cause with evidence, contributing factors, what went well/badly in detection and response, actions table. Never state a root cause that the evidence only suggests; label confidence.
