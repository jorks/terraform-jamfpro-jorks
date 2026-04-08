output "ids_by_key" {
  description = "Jamf Pro mobile device application IDs keyed by stable internal key."
  value = {
    for key, application in jamfpro_mobile_device_application.this : key => application.id
  }
}

output "names_by_key" {
  description = "Jamf Pro mobile device application names keyed by stable internal key."
  value = {
    for key, application in jamfpro_mobile_device_application.this : key => application.name
  }
}
