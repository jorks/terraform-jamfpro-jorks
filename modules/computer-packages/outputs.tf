output "ids_by_key" {
  description = "Jamf Pro package IDs keyed by stable internal key."
  value = {
    for key, package in jamfpro_package.this : key => package.id
  }
}

output "names_by_key" {
  description = "Jamf Pro package names keyed by stable internal key."
  value = {
    for key, package in jamfpro_package.this : key => package.package_name
  }
}
