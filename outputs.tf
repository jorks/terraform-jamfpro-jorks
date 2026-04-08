output "tenant_slug" {
  description = "Tenant slug associated with the active state."
  value       = var.tenant_slug
}

output "category_ids_by_key" {
  description = "Jamf Pro category IDs keyed by stable internal key."
  value       = module.categories.ids_by_key
}

output "category_names_by_key" {
  description = "Jamf Pro category display names keyed by stable internal key."
  value       = module.categories.names_by_key
}

output "computer_group_ids_by_key" {
  description = "Jamf Pro computer group IDs keyed by stable internal key."
  value       = module.computer_groups.ids_by_key
}

output "mobile_device_group_ids_by_key" {
  description = "Jamf Pro mobile device group IDs keyed by stable internal key."
  value       = module.mobile_device_groups.ids_by_key
}

output "user_group_ids_by_key" {
  description = "Jamf Pro user group IDs keyed by stable internal key."
  value       = module.user_groups.ids_by_key
}
