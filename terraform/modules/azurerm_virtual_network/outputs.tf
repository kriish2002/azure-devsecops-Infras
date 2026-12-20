output "vnet_ids" {
  description = "Virtual network IDs keyed by logical input name."
  value       = { for key, vnet in azurerm_virtual_network.vnets : key => vnet.id }
}

output "vnet_names" {
  description = "Virtual network names keyed by logical input name."
  value       = { for key, vnet in azurerm_virtual_network.vnets : key => vnet.name }
}
