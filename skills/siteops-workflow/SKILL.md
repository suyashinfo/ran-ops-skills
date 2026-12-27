---
name: siteops-workflow
description: Build and operate wireless site deployment/operations workflows: site registry, readiness gates, BOM/materials, milestone and SLA tracking, field photo QA and invoice gates. Use for site rollout, CX/logistics and field-operations tools.
---

# SiteOps Workflow

## Safety rules (all RAN work)
- Read-only by default. Never push config, reset a cell/site, or close a ticket without explicit human approval for that exact action, scope and window.
- State blast radius first: sites/cells/users affected, and what happens if the change is wrong.
- No secrets, credentials, subscriber data, or customer-identifying data in code, prompts, logs or commits. Use environment variables / secret store references only.
- Separate evidence from inference. Label every finding: Observed / Calculated / Inferred / Unknown.
- If data is missing, stale or contradictory, say so and stop that branch. Do not fill gaps with plausible numbers.

## Principles
- One site registry as source of truth; a site can be in one or multiple scopes, scopes share data instead of duplicating it.
- Automation only where it genuinely adds value. Engineers keep judgement: site survey, close-out package assessment, submissions, commercial decisions.
- The tool is an automation layer feeding systems of record, never a silent replacement for them.
- Photo/document QA flags for engineer review; it never alters submitted evidence.

## Workflow design
1. Model states and gates explicitly: readiness gate, material/BOM availability, milestone/SLA clocks, quality gate, invoice gate. A gate must state its entry evidence and who can override, with audit trail.
2. Cross-scope alerts: material shortage blocks field readiness; aged stock reallocation suggestions; SLA breach forecast, not just breach report.
3. Imports: CSV/Excel with header auto-mapping, validation report, no silent row drops. Exports must work on a phone: visible download/share sheet, filename and size shown, no silent failures.
4. Roles and audit: who changed what, when; stale-save conflict protection; offline field use with sync where needed.
5. Verify like a user: phone viewport, every tab, every export, mixed real-world input, empty and error states, before calling it done.

## Output format
Workflow spec first (states, gates, roles, alerts, reports), then build, then a verification checklist with pass/fail evidence.
