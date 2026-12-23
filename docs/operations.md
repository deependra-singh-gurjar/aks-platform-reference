# Operations guide

## Routine checks

- Review node and pod resource pressure, HPA behavior and pending workloads.
- Review Container Insights logs and managed Prometheus alerts.
- Test readiness/liveness probes and disruption behavior before upgrades.
- Review Azure Policy findings and Defender for Containers recommendations.
- Rotate application secrets in Key Vault and verify CSI refresh behavior.

## Upgrade strategy

- Use a maintenance window and the stable automatic-upgrade channel.
- Test Kubernetes upgrades in a non-production environment first.
- Keep PodDisruptionBudgets realistic so they do not block node drains.
- Validate deprecated APIs before every control-plane upgrade.

## Incident workflow

1. Establish blast radius and recent changes.
2. Check AKS resource health and control-plane diagnostics.
3. Inspect events, failed probes, resource pressure and network policy.
4. Roll back the workload release if evidence points to application change.
5. Preserve logs and document the corrective action.

