terraform {
  required_version = ">= 1.7.0"
}

module "network-bastion" {
  source = "../.."

  resource_group_name = "rg-example"
  location            = "eastus"

  workload    = "example"
  env         = "dev"
  owner       = "cloud-ops@copeland.com"
  cost_center = "CC-7200"

  bastion_hosts = {} # see README Inputs table / upstream module docs for the per-entry schema
}
