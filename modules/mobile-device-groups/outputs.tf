output "static_ids_by_key" {
  description = "Jamf Pro static mobile device group IDs keyed by stable internal key."
  value = {
    for key, group in jamfpro_static_mobile_device_group.this : key => group.id
  }
}

output "smart_ids_by_key" {
  description = "Jamf Pro smart mobile device group IDs keyed by stable internal key."
  value = {
    for key, group in jamfpro_smart_mobile_device_group_v1.this : key => group.id
  }
}

output "ids_by_key" {
  description = "Jamf Pro mobile device group IDs keyed by stable internal key."
  value = merge(
    {
      for key, group in jamfpro_static_mobile_device_group.this : key => group.id
    },
    {
      for key, group in jamfpro_smart_mobile_device_group_v1.this : key => group.id
    },
  )
}

output "names_by_key" {
  description = "Jamf Pro mobile device group names keyed by stable internal key."
  value = merge(
    {
      for key, group in jamfpro_static_mobile_device_group.this : key => group.name
    },
    {
      for key, group in jamfpro_smart_mobile_device_group_v1.this : key => group.name
    },
  )
}
