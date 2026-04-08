output "ids_by_key" {
  description = "Jamf Pro user group IDs keyed by stable internal key."
  value = {
    for key, group in jamfpro_user_group.this : key => group.id
  }
}

output "names_by_key" {
  description = "Jamf Pro user group names keyed by stable internal key."
  value = {
    for key, group in jamfpro_user_group.this : key => group.name
  }
}
