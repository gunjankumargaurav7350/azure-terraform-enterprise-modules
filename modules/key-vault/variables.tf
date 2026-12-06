variable "name" {
  type        = string
  description = "Globally unique Key Vault name."
}

variable "location" {
  type        = string
  description = "Azure region."
}

variable "resource_group_name" {
  type        = string
  description = "Resource group hosting the Key Vault."
}

variable "sku_name" {
  type        = string
  description = "Key Vault SKU (standard or premium)."
  default     = "premium"
}

variable "soft_delete_retention_days" {
  type        = number
  description = "Soft-delete retention days (7-90)."
  default     = 90
}

variable "purge_protection_enabled" {
  type        = bool
  description = "Prevent permanent Key Vault deletion during retention."
  default     = true
}

variable "enable_rbac_authorization" {
  type        = bool
  description = "Use Azure RBAC for Key Vault data-plane permissions."
  default     = false
}

variable "public_network_access_enabled" {
  type        = bool
  description = "Whether public network access is permitted."
  default     = false
}

variable "network_acls" {
  type = object({
    bypass                     = string
    default_action             = string
    ip_rules                   = optional(list(string))
    virtual_network_subnet_ids = optional(list(string))
  })
  description = "Key Vault network ACL rules."
  default     = null
}

variable "access_policies" {
  type = map(object({
    object_id               = string
    key_permissions         = optional(list(string))
    secret_permissions      = optional(list(string))
    certificate_permissions = optional(list(string))
  }))
  description = "Access policies keyed by principal label."
  default     = {}
}

variable "tags" {
  type        = map(string)
  description = "Governance tags."
  default     = {}
}
