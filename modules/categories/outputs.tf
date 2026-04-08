output "ids_by_key" {
  description = "Jamf Pro category IDs keyed by stable internal key."
  value = {
    for key, category in jamfpro_category.this : key => category.id
  }
}

output "names_by_key" {
  description = "Jamf Pro category display names keyed by stable internal key."
  value = {
    for key, category in jamfpro_category.this : key => category.name
  }
}
