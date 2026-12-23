# Production-Style AKS Platform Reference

An original, compact AKS platform portfolio project demonstrating Terraform, Azure CNI Overlay with Cilium, Microsoft Entra Workload Identity, Key Vault, managed observability foundations, Helm, autoscaling, disruption controls, and CI validation.

> This is a personal reference architecture, not employer or customer code. It deploys billable Azure resources only if you explicitly run Terraform. Review quota, region availability, network ranges and cost first.

## Platform capabilities

- AKS Standard tier with availability-zone-aware system nodes
- Azure CNI Overlay and Cilium dataplane/network policy
- Private API server by default
- OIDC issuer and Workload Identity federation
- ACR image pulls through managed identity
- Key Vault with RBAC and workload-scoped identity
- Container Insights, Log Analytics, Azure Monitor workspace and Managed Grafana foundation
- Cluster autoscaling, automatic patch upgrades and maintenance window
- FastAPI sample with health/readiness endpoints
- Non-root, read-only container runtime
- Helm deployment with HPA, PDB, topology spread and default-deny network policy
- Terraform, Python, container, Helm and security checks in GitHub Actions

## Architecture

```mermaid
flowchart TB
  Dev[Developer / GitHub Actions]
  ACR[Azure Container Registry]
  AKS[Private AKS Standard\nAzure CNI Overlay + Cilium]
  Sys[System node pool\nAutoscaling + zones]
  App[platform-api pods\nHPA + PDB + probes]
  WI[Entra Workload Identity]
  KV[Azure Key Vault\nRBAC]
  LAW[Log Analytics\nContainer Insights]
  AMW[Azure Monitor Workspace]
  AMG[Azure Managed Grafana]

  Dev --> ACR
  ACR --> AKS
  AKS --> Sys
  AKS --> App
  App --> WI --> KV
  AKS --> LAW
  AKS --> AMW --> AMG
```

## Validate without Azure

```bash
cd infra
terraform fmt -check
terraform init -backend=false
terraform validate

cd ../app
python -m venv .venv
source .venv/bin/activate
pip install -r requirements-dev.txt
pytest

cd ../charts/platform-api
helm lint .
```

## Deployment workflow

See [docs/deployment.md](docs/deployment.md). Deployment is intentionally manual and requires explicit Azure context and quota review.

## Production decisions

See [docs/architecture.md](docs/architecture.md) and [docs/operations.md](docs/operations.md).

## Author

Deependra Singh Gurjar — Azure Platform and Cloud Automation Engineer

