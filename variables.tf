variable "resource_group_name" {
  description = "Name of the existing resource group to deploy every resource in this module call into. This module does not create the resource group itself."
  type        = string
}

variable "location" {
  description = "Azure region for every resource created by this module call."
  type        = string
}

variable "tags" {
  description = "Default tags applied to every resource created by this module call (e.g. the output of terraform-azure-tags). Overridden per-resource by that resource's own `tags` attribute, if set."
  type        = map(string)
  default     = {}
}

variable "enable_telemetry" {
  description = "Default AVM telemetry opt-in/out applied to every resource created by this module call. See https://aka.ms/avm/telemetry. Overridden per-resource by that resource's own `enable_telemetry` attribute, if set."
  type        = bool
  default     = true
}

variable "bastion_hosts" {
  description = "Map of Azure Bastion hosts to create, keyed by an arbitrary caller-chosen map key. Mirrors the inputs of Azure/avm-res-network-bastionhost/azurerm v0.9.0 (https://registry.terraform.io/modules/Azure/avm-res-network-bastionhost/azurerm/0.9.0) 1:1 -- see upstream docs for the schema of any field typed `any`. `name`, `tags` and `enable_telemetry` (where present upstream) are handled specially by this wrapper; every other field is passed straight through unmodified."
  type = map(object({
    name                      = string
    tags                      = optional(map(string))
    enable_telemetry          = optional(bool)
    file_copy_enabled         = optional(bool, null)
    sku                       = optional(string, null)
    virtual_network_id        = optional(string, null)
    lock                      = optional(any, null)
    ip_configuration          = optional(any, null)
    private_only_enabled      = optional(bool, null)
    scale_units               = optional(number, null)
    ip_connect_enabled        = optional(bool, null)
    kerberos_enabled          = optional(bool, null)
    copy_paste_enabled        = optional(bool, null)
    zones                     = optional(set(string), ["1", "2", "3"])
    session_recording_enabled = optional(bool, null)
    shareable_link_enabled    = optional(bool, null)
    tunneling_enabled         = optional(bool, null)
    diagnostic_settings       = optional(any, null)
    role_assignments          = optional(any, null)
  }))
  default = {}
}
