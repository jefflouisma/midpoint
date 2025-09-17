# Database Restore Runbook

1. Identify restore point and confirm with stakeholders.
2. Create a new restore instance/snapshot in Cloud SQL.
3. Point staging to restored instance for validation.
4. Approve and cut over prod after validation; update connection strings/secrets.
