# Midpoint Monorepo

This repository is a GitOps-friendly monorepo for infrastructure (Terraform), Kubernetes (Helm), and CI/CD (GitHub Actions).

## Structure
- infra/terraform/modules: reusable Terraform modules
- infra/terraform/envs: env-specific Terraform
- k8s/helm/midpoint: Helm chart
- k8s/envs: env values (prod has blue/green)
- .github/workflows: CI/CD
- runbooks: operational guides
- policies: security policies

## Workflows
Required checks: commitlint, dco, terraform, build
Deployments: deploy (push main), cutover (manual)

See `PRD.txt` and `.taskmaster/tasks/tasks.json` for the plan and progress.
