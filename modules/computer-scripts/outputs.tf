output "ids_by_key" {
  description = "Jamf Pro script IDs keyed by stable internal key."
  value = {
    for key, script in jamfpro_script.this : key => script.id
  }
}

output "names_by_key" {
  description = "Jamf Pro script names keyed by stable internal key."
  value = {
    for key, script in jamfpro_script.this : key => script.name
  }
}
