# Example prompts

- Use ran-kpi-analysis on this hourly PM export. Rank worst cells by traffic-weighted impact and tell me what data is missing.
- Use ran-alarm-correlation on this alarm dump. Find the parent alarm and suppress consequential alarms, keeping counts.
- Use cm-dump-audit to compare this RAML dump against last week's. Show drift by severity.
- Use neighbour-rf-audit: check PCI confusion and missing neighbours for this cluster.
- Use config-change-safety to write the MOP for this parameter change, with rollback triggers.
- Use noc-rca to build the timeline and RCA for last night's outage.
- Use oss-api-integration to design PM/FM ingestion from our OSS into Postgres.
- Use siteops-workflow to add a readiness gate that blocks dispatch when BOM is short.
