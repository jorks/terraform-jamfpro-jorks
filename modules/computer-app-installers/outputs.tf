output "ids_by_key" {
  description = "Jamf Pro App Installer deployment IDs keyed by stable internal key."
  value = {
    for key, installer in jamfpro_app_installer.this : key => installer.id
  }
}

output "names_by_key" {
  description = "Jamf Pro App Installer deployment names keyed by stable internal key."
  value = {
    for key, installer in jamfpro_app_installer.this : key => installer.name
  }
}
