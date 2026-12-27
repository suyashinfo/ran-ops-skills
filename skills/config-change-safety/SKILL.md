---
name: config-change-safety
description: Prepare safe RAN configuration changes: MOP, blast radius, pre/post checks, rollback and approval gates. Use before any parameter, neighbour, feature or software change on a live network.
---

# Config Change Safety

## Safety rules (all RAN work)
- Read-only by default. Never push config, reset a cell/site, or close a ticket without explicit human approval for that exact action, scope and window.
- State blast radius first: sites/cells/users affected, and what happens if the change is wrong.
- No secrets, credentials, subscriber data, or customer-identifying data in code, prompts, logs or commits. Use environment variables / secret store references only.
- Separate evidence from inference. Label every finding: Observed / Calculated / Inferred / Unknown.
- If data is missing, stale or contradictory, say so and stop that branch. Do not fill gaps with plausible numbers.

## Required before any change
1. Change statement: what, why, exact scope (sites/cells/MOs), vendor/release, requested window, owner, approver.
2. Blast radius: cells, traffic, users, services, dependencies; worst credible outcome.
3. Pre-checks: current config snapshot, KPI baseline (same hours), active alarms, transport/power health, licence/feature readiness.
4. Step-by-step MOP with verification after each step and a stop condition.
5. Rollback: exact trigger thresholds, rollback steps, rollback duration, who can call it.
6. Post-checks: KPI and alarm comparison at defined intervals, success/failure criteria decided before the change.
7. Communications: NOC, field, customer/enterprise notice if applicable, ticket update points.

## Automation rule
Claude may prepare, validate and simulate. A human approves and executes, or explicitly authorises a named automation run for that scope and window. Approval for one change never carries to the next.

## Output format
MOP document: summary, risk, scope table, pre-checks, steps, verification, rollback, post-check schedule, sign-off block. Flag any missing item as BLOCKER, do not paper over it.
