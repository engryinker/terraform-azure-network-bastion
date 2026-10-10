output "bastion_hosts" {
  description = "Map (same keys as var.bastion_hosts) of every output from each Azure Bastion hosts created -- see upstream module docs for the full shape."
  value       = module.bastion_host
}
