variable "name" {
  type        = string
  description = "Name of the Application Gateway."
}

variable "resource_group_name" {
  type        = string
  description = "Resource group name."
}

variable "location" {
  type        = string
  description = "Azure region."
}

variable "subnet_id" {
  type        = string
  description = "Dedicated Application Gateway subnet ID."
}

variable "sku_name" {
  type        = string
  description = "Application Gateway SKU name."
  default     = "WAF_v2"
}

variable "sku_tier" {
  type        = string
  description = "Application Gateway SKU tier."
  default     = "WAF_v2"
}

variable "capacity" {
  type        = number
  description = "Static instance count when autoscale is unused."
  default     = 2
}

variable "zones" {
  type        = list(string)
  description = "Availability zones for high availability."
  default     = ["1", "2", "3"]
}

variable "autoscale_configuration" {
  type = object({
    min_capacity = number
    max_capacity = number
  })
  description = "Autoscale capacity bounds."
  default = {
    min_capacity = 2
    max_capacity = 10
  }
}

variable "frontend_ports" {
  type        = map(number)
  description = "Frontend port bindings."
  default = {
    "http-port"  = 80
    "https-port" = 443
  }
}

variable "backend_address_pools" {
  type = map(object({
    ip_addresses = optional(list(string))
    fqdns        = optional(list(string))
  }))
  description = "Backend address pools keyed by pool name."
  default     = {}
}

variable "backend_http_settings" {
  type = map(object({
    cookie_based_affinity = string
    port                  = number
    protocol              = string
    request_timeout       = optional(number, 20)
    probe_name            = optional(string)
    host_name             = optional(string)
  }))
  description = "Backend HTTP settings keyed by setting name."
  default     = {}
}

variable "http_listeners" {
  type = map(object({
    frontend_port_name   = string
    protocol             = string
    host_name            = optional(string)
    ssl_certificate_name = optional(string)
  }))
  description = "HTTP/HTTPS listeners keyed by listener name."
  default     = {}
}

variable "request_routing_rules" {
  type = map(object({
    rule_type                  = string
    http_listener_name         = string
    backend_address_pool_name  = optional(string)
    backend_http_settings_name = optional(string)
    priority                   = number
  }))
  description = "Request routing rules keyed by rule name."
  default     = {}
}

variable "probes" {
  type = map(object({
    protocol            = string
    path                = string
    host                = optional(string)
    interval            = optional(number, 30)
    timeout             = optional(number, 30)
    unhealthy_threshold = optional(number, 3)
  }))
  description = "Custom health probes keyed by probe name."
  default     = {}
}

variable "tags" {
  type        = map(string)
  description = "Resource tags."
  default     = {}
}
