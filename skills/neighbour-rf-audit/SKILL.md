---
name: neighbour-rf-audit
description: Audit RAN neighbour relations and RF identity planning: missing/redundant neighbours, PCI collision/confusion, ANR quality and overshoot indicators. Use for mobility failure and RF optimisation analysis.
---

# Neighbour and RF Audit

## Safety rules (all RAN work)
- Read-only by default. Never push config, reset a cell/site, or close a ticket without explicit human approval for that exact action, scope and window.
- State blast radius first: sites/cells/users affected, and what happens if the change is wrong.
- No secrets, credentials, subscriber data, or customer-identifying data in code, prompts, logs or commits. Use environment variables / secret store references only.
- Separate evidence from inference. Label every finding: Observed / Calculated / Inferred / Unknown.
- If data is missing, stale or contradictory, say so and stop that branch. Do not fill gaps with plausible numbers.

## Workflow
1. Confirm inputs: cell inventory with lat/long, azimuth, band, PCI/PSC, TAC, neighbour list, HO counters, drive-test or MDT/PM measurements if available.
2. Check identity: PCI collision (same PCI, overlapping coverage), PCI confusion (same PCI in one cell's neighbour list), duplicate cell IDs.
3. Check neighbours: missing (strong measured cell not in list), redundant (no HO attempts/success in period), one-way relations, inter-frequency/inter-RAT gaps, neighbour list size limits.
4. Check mobility evidence: HO attempts, success, failure causes, ping-pong, too-early/too-late HO indicators.
5. Rank recommendations by expected impact and risk; one change batch at a time, with pre/post KPI check defined.

## Output format
Findings by type with cell pairs and evidence, recommended add/remove/modify list as a reviewable table, expected KPI effect, risk, and the exact pre/post measurement plan. No neighbour change is applied without human approval.
## Guardrails
Distance alone does not prove a neighbour is needed or redundant. Require measurement or HO evidence, or label the recommendation as inferred.
