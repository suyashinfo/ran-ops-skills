---
name: cm-dump-audit
description: Parse and audit RAN configuration dumps (Nokia NetAct RAML XML, Ericsson ENM/Moshell, generic XML/JSON/CSV CM exports) against golden config and parameter rules. Use for CM audits, parameter drift and pre-change checks.
---

# CM Dump Audit

## Safety rules (all RAN work)
- Read-only by default. Never push config, reset a cell/site, or close a ticket without explicit human approval for that exact action, scope and window.
- State blast radius first: sites/cells/users affected, and what happens if the change is wrong.
- No secrets, credentials, subscriber data, or customer-identifying data in code, prompts, logs or commits. Use environment variables / secret store references only.
- Separate evidence from inference. Label every finding: Observed / Calculated / Inferred / Unknown.
- If data is missing, stale or contradictory, say so and stop that branch. Do not fill gaps with plausible numbers.

## Workflow
1. Identify format, vendor, release, dump date, scope and completeness. Large dumps: stream-parse (iterparse), never load whole XML into memory blindly.
2. Build inventory: sites, cells, MOs, relations, neighbours, with stable IDs. Report orphans and duplicates.
3. Normalise parameter names/units per vendor/release; keep raw value beside normalised value.
4. Audit against golden config / rule set: missing, extra, out-of-range, inconsistent across sectors/carriers, drift from baseline dump.
5. Classify findings: service-impacting / KPI-risk / hygiene. Show count, examples, affected cells.
6. Generate a remediation plan as a reviewable diff. Do not apply it.

## Checks to always run
PCI and root sequence, TAC/LAC, cell identity uniqueness, neighbour relations both directions, frequency/bandwidth consistency, power settings, feature/licence flags, alarm/PM reporting enabled, time sync and transport parameters present.

## Output format
Dump provenance, inventory counts, findings table (rule, severity, count, example cells, expected vs actual), remediation diff summary, items that could not be checked and why.
