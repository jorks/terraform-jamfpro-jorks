data "jamfpro_device_enrollments" "external_by_key" {
  for_each = var.external_device_enrollment_names_by_key

  name = trimspace(each.value)
}

locals {
  external_device_enrollment_ids_by_key = {
    for key, enrollment in data.jamfpro_device_enrollments.external_by_key :
    key => tonumber(enrollment.id)
  }

  external_device_enrollment_names_resolved_by_key = {
    for key, enrollment in data.jamfpro_device_enrollments.external_by_key :
    key => enrollment.name
  }
}
