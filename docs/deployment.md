# Deployment guide

## Prerequisites

- Terraform 1.6+
- Azure CLI and an authenticated Azure account
- Azure subscription with regional AKS vCPU capacity
- Permissions to create role assignments
- Docker and Helm for application packaging

## Before deployment

1. Select and verify the Azure subscription and location.
2. Check AKS VM-family vCPU quota and service availability.
3. Confirm the VNet, service and DNS CIDRs do not overlap connected networks.
4. Copy `infra/terraform.tfvars.example` to an untracked `terraform.tfvars`.
5. Decide whether private-cluster access is available from your operator network.
6. Configure a secured remote backend for shared state.

## Infrastructure

```bash
cd infra
terraform init
terraform fmt -check
terraform validate
terraform plan -out main.tfplan
terraform apply main.tfplan
```

## Workload

Build and push the image using your approved supply-chain process. Then install the chart using Terraform outputs:

```bash
helm upgrade --install platform-api ../charts/platform-api \
  --namespace platform-api --create-namespace \
  --set image.repository="<registry>/platform-api" \
  --set image.tag="<immutable-tag>" \
  --set workloadIdentity.clientId="<terraform-output-client-id>"
```

Never place registry passwords or cloud credentials in Helm values.

