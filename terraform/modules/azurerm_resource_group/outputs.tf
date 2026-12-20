output "resource_group_ids" {
  description = "Resource group IDs keyed by logical input name."
  value       = { for key, rg in azurerm_resource_group.this : key => rg.id }
}

output "resource_group_names" {
  description = "Resource group names keyed by logical input name."
  value       = { for key, rg in azurerm_resource_group.this : key => rg.name }
}
