data "azurerm_resource_group" "this" {
  name = var.resource_group_name
}

module "bastion_host" {
  source   = "Azure/avm-res-network-bastionhost/azurerm"
  version  = "0.9.0"
  for_each = var.bastion_hosts

  name                      = local.bastion_hosts_names[each.key]
  location                  = var.location
  parent_id                 = data.azurerm_resource_group.this.id
  tags                      = local.bastion_hosts_tags[each.key]
  enable_telemetry          = coalesce(each.value.enable_telemetry, var.enable_telemetry)
  file_copy_enabled         = each.value.file_copy_enabled
  sku                       = each.value.sku
  virtual_network_id        = each.value.virtual_network_id
  lock                      = each.value.lock
  ip_configuration          = each.value.ip_configuration
  private_only_enabled      = each.value.private_only_enabled
  scale_units               = each.value.scale_units
  ip_connect_enabled        = each.value.ip_connect_enabled
  kerberos_enabled          = each.value.kerberos_enabled
  copy_paste_enabled        = each.value.copy_paste_enabled
  zones                     = each.value.zones
  session_recording_enabled = each.value.session_recording_enabled
  shareable_link_enabled    = each.value.shareable_link_enabled
  tunneling_enabled         = each.value.tunneling_enabled
  diagnostic_settings       = each.value.diagnostic_settings
  role_assignments          = each.value.role_assignments
}
