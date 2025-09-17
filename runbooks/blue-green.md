# Blue-Green Deployment Runbook

## Overview
Blue-green strategy uses two prod configurations: `values-blue.yaml` and `values-green.yaml`.

## Steps
1. Ensure the new version is deployed to the idle color using the `deploy` workflow.
2. Verify health checks and logs.
3. Trigger `cutover` workflow to switch traffic (placeholder here).
4. Monitor metrics; if issues, rollback by re-running cutover to prior color.
