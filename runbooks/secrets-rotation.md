# Secrets Rotation Runbook

1. Generate new secrets and store in secret manager (cloud-specific).
2. Update Kubernetes secrets via Helm values or sealed secrets.
3. Redeploy using `deploy` workflow.
4. Verify applications consume new secrets; revoke old secrets.
