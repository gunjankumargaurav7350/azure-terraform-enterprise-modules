variable "name" {
  type        = string
  description = "Name of the AKS cluster."
}

variable "location" {
  type        = string
  description = "Azure region for the AKS cluster."
}

variable "resource_group_name" {
  type        = string
  description = "Resource group hosting the AKS cluster."
}

variable "dns_prefix" {
  type        = string
  description = "DNS prefix for the AKS API server."
}

variable "kubernetes_version" {
  type        = string
  description = "Kubernetes version for the AKS control plane."
  default     = "1.30"
}

variable "default_node_pool" {
  type = object({
    name                = string
    node_count          = number
    vm_size             = string
    vnet_subnet_id      = string
    zones               = optional(list(string))
    enable_auto_scaling = optional(bool)
    min_count           = optional(number)
    max_count           = optional(number)
    os_disk_size_gb     = optional(number)
    os_disk_type        = optional(string)
  })
  description = "Default system node pool configuration."
}

variable "network_profile" {
  type = object({
    network_plugin = string
    network_policy = optional(string)
  })
  description = "AKS networking configuration."
  default = {
    network_plugin = "azure"
    network_policy = "azure"
  }
}

variable "app_gateway_id" {
  type        = string
  description = "Optional Application Gateway ID for AGIC integration."
  default     = null
}

variable "enable_key_vault_secrets_provider" {
  type        = bool
  description = "Enable Azure Key Vault CSI secrets provider add-on."
  default     = true
}

variable "log_analytics_workspace_id" {
  type        = string
  description = "Optional Log Analytics Workspace ID for Container Insights."
  default     = null
}

variable "tags" {
  type        = map(string)
  description = "Governance tags applied to AKS resources."
  default     = {}
}
