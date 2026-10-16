# terraform-azure-network-bastion

Org-standard Terraform wrapper for: **Azure Bastion hosts**.

Deploys into an existing resource group (passed in via `resource_group_name` / `location`) -- this module does not create the resource group itself. Compose with [terraform-azure-naming](https://github.com/engryinker/terraform-azure-naming) for names and [terraform-azure-tags](https://github.com/engryinker/terraform-azure-tags) for the `tags` input.

## Usage

```hcl
module "network-bastion" {
  source = "git::https://github.com/engryinker/terraform-azure-network-bastion.git?ref=v1.0.0"

  resource_group_name = azurerm_resource_group.this.name
  location            = azurerm_resource_group.this.location
  tags                = module.tags.tags

  bastion_hosts = {
    example = {
      # see Inputs below -- every field upstream supports, see linked AVM module docs for the full schema
    }
  }
}
```

See [`examples/basic`](examples/basic) for a minimal runnable (zero-instance) example.

## Inputs

Beyond the standard `resource_group_name`, `location`, `tags`, `enable_telemetry` module-level variables, each map variable below mirrors its upstream AVM module's inputs 1:1 (fields typed `any` carry complex nested upstream schemas -- see the linked module docs):

### `bastion_hosts` (Azure Bastion hosts)

Wraps [Azure/avm-res-network-bastionhost/azurerm](https://registry.terraform.io/modules/Azure/avm-res-network-bastionhost/azurerm/0.9.0) v0.9.0.

| Field | Type | Required | Notes |
| --- | --- | --- | --- |
| `name` | `string` | yes | Resource name. |
| `file_copy_enabled` | `bool` | no |  |
| `sku` | `string` | no |  |
| `virtual_network_id` | `string` | no |  |
| `lock` | `any` | no |  |
| `ip_configuration` | `any` | no |  |
| `private_only_enabled` | `bool` | no |  |
| `scale_units` | `number` | no |  |
| `ip_connect_enabled` | `bool` | no |  |
| `kerberos_enabled` | `bool` | no |  |
| `copy_paste_enabled` | `bool` | no |  |
| `zones` | `set(string)` | no |  |
| `session_recording_enabled` | `bool` | no |  |
| `shareable_link_enabled` | `bool` | no |  |
| `tunneling_enabled` | `bool` | no |  |
| `diagnostic_settings` | `any` | no |  |
| `role_assignments` | `any` | no |  |
| `tags` | `map(string)` | no | Overrides the module-level `tags` for this entry only. |
| `enable_telemetry` | `bool` | no | Overrides the module-level `enable_telemetry` for this entry only. |

## Outputs

- `bastion_hosts` -- map (same keys as the input) of every output from each created Azure Bastion hosts.
