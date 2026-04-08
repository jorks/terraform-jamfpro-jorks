output "ids_by_key" {
  description = "Jamf Pro policy IDs keyed by stable internal key."
  value = {
    for key, policy in jamfpro_policy.this : key => policy.id
  }
}

output "names_by_key" {
  description = "Jamf Pro policy names keyed by stable internal key."
  value = {
    for key, policy in jamfpro_policy.this : key => policy.name
  }
}
