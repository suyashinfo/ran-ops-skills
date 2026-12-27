---
name: oss-api-integration
description: Design and build integrations with telecom OSS/NMS systems and network data sources: REST, SOAP, SNMP, NETCONF/YANG, Kafka, SFTP file drops for PM/FM/CM. Use when building network operations software or automation tools.
---

# OSS API Integration

## Safety rules (all RAN work)
- Read-only by default. Never push config, reset a cell/site, or close a ticket without explicit human approval for that exact action, scope and window.
- State blast radius first: sites/cells/users affected, and what happens if the change is wrong.
- No secrets, credentials, subscriber data, or customer-identifying data in code, prompts, logs or commits. Use environment variables / secret store references only.
- Separate evidence from inference. Label every finding: Observed / Calculated / Inferred / Unknown.
- If data is missing, stale or contradictory, say so and stop that branch. Do not fill gaps with plausible numbers.

## Design first
1. Source system, owner, data type (PM/FM/CM/inventory/ticket), volume, latency need, retention.
2. Prefer in order: vendor supported API, streaming/event feed, scheduled file export, database read replica. Avoid screen-scraping and direct production DB writes.
3. Contract: schema, units, timezone, ID stability, pagination, rate limits, error codes, versioning. Mock the API before building against it.
4. Idempotency and replay: every ingest must be safely re-runnable; store raw payload plus parsed records; watermark by source time.
5. Resilience: retries with backoff, dead-letter queue, schema-change detection, data-quality checks (missing intervals, duplicates, late files).
6. Security: least-privilege service account, read-only first, secrets in vault/env, audit log of every write action.

## Build standards
Typed models for records, tests with recorded sample payloads (sanitised), contract tests, structured logging, health endpoint, runbook. For transport/IP devices, Nornir + Netmiko/NAPALM patterns apply; for RAN, use vendor OSS interfaces, not CLI scraping.

## Output format
Integration design: source contract, data flow, schema, failure modes, security, test plan, rollout and rollback. Then code.
