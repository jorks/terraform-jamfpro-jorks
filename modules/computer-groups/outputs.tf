output "static_ids_by_key" {
  description = "Jamf Pro static computer group IDs keyed by stable internal key."
  value = {
    for key, group in jamfpro_static_computer_group.this : key => group.id
  }
}

output "smart_ids_by_key" {
  description = "Jamf Pro smart computer group IDs keyed by stable internal key."
  value = {
    for key, group in jamfpro_smart_computer_group_v2.this : key => group.id
  }
}

output "ids_by_key" {
  description = "Jamf Pro computer group IDs keyed by stable internal key."
  value = merge(
    {
      for key, group in jamfpro_static_computer_group.this : key => group.id
    },
    {
      for key, group in jamfpro_smart_computer_group_v2.this : key => group.id
    },
  )
}

output "names_by_key" {
  description = "Jamf Pro computer group names keyed by stable internal key."
  value = merge(
    {
      for key, group in jamfpro_static_computer_group.this : key => group.name
    },
    {
      for key, group in jamfpro_smart_computer_group_v2.this : key => group.name
    },
  )
}
