# Failover Runbook

1. Determine failure scope (cluster, region, service).
2. Promote standby resources or switch GKE cluster context.
3. Re-run `deploy` workflow targeting the failover environment.
4. Validate SLOs and notify stakeholders.
