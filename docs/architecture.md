# Architecture decisions

## AKS Standard

Standard is used instead of AKS Automatic because this project demonstrates explicit Day-0 choices: private API access, CNI mode, Cilium, subnet sizing, node configuration, identity and outbound behavior.

## Networking

Azure CNI Overlay prevents pod IP consumption from exhausting the VNet subnet while retaining Azure-native networking. Cilium supplies eBPF-based dataplane and network policy. The Helm chart starts with default-deny ingress and egress, then permits DNS and traffic to the application port.

## Identity

The cluster enables OIDC and Workload Identity. Terraform creates a user-assigned managed identity and federates it to the `platform-api` Kubernetes service account. No client secret is generated. A scoped Key Vault Secrets User assignment demonstrates least-privilege data-plane access.

## Reliability

The system node pool spans three zones and autoscales. The workload defines two replicas, probes, an HPA, a PodDisruptionBudget and topology-spread constraints. These controls reduce risk but do not promise zero downtime.

## Observability

Container Insights sends cluster logs to Log Analytics. Azure Monitor workspace and Managed Grafana resources establish a managed metrics foundation; production teams should complete current Azure Monitor managed Prometheus rule-group and data-collection configuration for their subscription and region.

## Cost trade-offs

Private AKS, zone-aware nodes, Log Analytics and Managed Grafana are production-oriented and billable. For a learning deployment, disable Managed Grafana and reduce node counts only after understanding the reliability trade-off.

