output "AZURE_RESOURCE_GROUP" {
  value = azurerm_resource_group.this.name
}

output "AKS_CLUSTER_NAME" {
  value = azurerm_kubernetes_cluster.this.name
}

output "ACR_LOGIN_SERVER" {
  value = azurerm_container_registry.this.login_server
}

output "WORKLOAD_IDENTITY_CLIENT_ID" {
  value = azurerm_user_assigned_identity.workload.client_id
}

output "KEY_VAULT_NAME" {
  value = azurerm_key_vault.this.name
}

output "GRAFANA_ENDPOINT" {
  value = var.enable_managed_grafana ? azurerm_dashboard_grafana.this[0].endpoint : null
}

