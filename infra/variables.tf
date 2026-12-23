variable "environment_name" {
  description = "Short environment name used in resource names."
  type        = string
  default     = "portfolio"

  validation {
    condition     = can(regex("^[a-z0-9-]{2,12}$", var.environment_name))
    error_message = "environment_name must use 2-12 lowercase letters, numbers, or hyphens."
  }
}

variable "location" {
  description = "Azure region."
  type        = string
  default     = "westeurope"
}

variable "vnet_address_space" {
  description = "VNet address space."
  type        = list(string)
  default     = ["10.40.0.0/16"]
}

variable "aks_subnet_prefixes" {
  description = "AKS node subnet CIDRs."
  type        = list(string)
  default     = ["10.40.0.0/20"]
}

variable "service_cidr" {
  description = "Kubernetes service CIDR; must not overlap the VNet."
  type        = string
  default     = "10.41.0.0/16"
}

variable "dns_service_ip" {
  description = "Kubernetes DNS service IP inside service_cidr."
  type        = string
  default     = "10.41.0.10"
}

variable "pod_cidr" {
  description = "Overlay pod CIDR; must not overlap connected networks."
  type        = string
  default     = "10.42.0.0/16"
}

variable "private_cluster_enabled" {
  description = "Use a private AKS API server."
  type        = bool
  default     = true
}

variable "system_node_vm_size" {
  description = "VM size for the dedicated system node pool. Avoid burstable SKUs for production."
  type        = string
  default     = "Standard_D4ds_v5"
}

variable "system_node_min_count" {
  type    = number
  default = 2
}

variable "system_node_max_count" {
  type    = number
  default = 5
}

variable "enable_managed_grafana" {
  description = "Create Azure Managed Grafana for the observability foundation."
  type        = bool
  default     = true
}

variable "tags" {
  description = "Common Azure tags."
  type        = map(string)
  default = {
    environment = "portfolio"
    managed-by  = "terraform"
    owner       = "platform-engineering"
    workload    = "aks-platform-reference"
  }
}

