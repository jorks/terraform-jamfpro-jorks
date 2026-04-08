output "ids_by_key" {
  description = "Jamf Pro mobile device configuration profile IDs keyed by stable internal key."
  value = {
    for key, profile in jamfpro_mobile_device_configuration_profile_plist.this : key => profile.id
  }
}

output "names_by_key" {
  description = "Jamf Pro mobile device configuration profile names keyed by stable internal key."
  value = {
    for key, profile in jamfpro_mobile_device_configuration_profile_plist.this : key => profile.name
  }
}
