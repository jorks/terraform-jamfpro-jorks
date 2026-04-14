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

output "computer_script_ids_by_key" {
  description = "Jamf Pro script IDs keyed by stable internal key."
  value       = module.computer_scripts.ids_by_key
}

output "computer_package_ids_by_key" {
  description = "Jamf Pro package IDs keyed by stable internal key."
  value       = module.computer_packages.ids_by_key
}

output "computer_policy_ids_by_key" {
  description = "Jamf Pro policy IDs keyed by stable internal key."
  value       = module.computer_policies.ids_by_key
}

output "computer_app_installer_ids_by_key" {
  description = "Jamf Pro App Installer deployment IDs keyed by stable internal key."
  value       = module.computer_app_installers.ids_by_key
}

output "computer_configuration_profile_ids_by_key" {
  description = "Jamf Pro macOS configuration profile IDs keyed by stable internal key."
  value       = module.computer_configuration_profiles.ids_by_key
}

output "mobile_device_application_ids_by_key" {
  description = "Jamf Pro mobile device application IDs keyed by stable internal key."
  value       = module.mobile_device_applications.ids_by_key
}

output "mobile_device_configuration_profile_ids_by_key" {
  description = "Jamf Pro mobile device configuration profile IDs keyed by stable internal key."
  value       = module.mobile_device_configuration_profiles.ids_by_key
}

output "external_device_enrollment_ids_by_key" {
  description = "Existing Jamf Pro device enrollment instance IDs keyed by stable internal key."
  value       = local.external_device_enrollment_ids_by_key
}

output "external_device_enrollment_names_resolved_by_key" {
  description = "Existing Jamf Pro device enrollment instance names keyed by stable internal key."
  value       = local.external_device_enrollment_names_resolved_by_key
}
