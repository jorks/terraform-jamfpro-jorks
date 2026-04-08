resource "jamfpro_package" "this" {
  for_each = var.packages

  package_name          = each.value.package_name
  package_file_source   = each.value.package_file_source
  category_id           = try(each.value.category_id, null)
  info                  = try(each.value.info, null)
  notes                 = try(each.value.notes, null)
  priority              = try(each.value.priority, 10)
  reboot_required       = try(each.value.reboot_required, false)
  fill_user_template    = try(each.value.fill_user_template, false)
  fill_existing_users   = try(each.value.fill_existing_users, false)
  os_requirements       = try(each.value.os_requirements, null)
  swu                   = try(each.value.swu, false)
  self_heal_notify      = try(each.value.self_heal_notify, false)
  os_install            = try(each.value.os_install, false)
  serial_number         = try(each.value.serial_number, null)
  suppress_updates      = try(each.value.suppress_updates, false)
  ignore_conflicts      = try(each.value.ignore_conflicts, false)
  suppress_from_dock    = try(each.value.suppress_from_dock, false)
  suppress_eula         = try(each.value.suppress_eula, false)
  suppress_registration = try(each.value.suppress_registration, false)
  manifest              = try(each.value.manifest, null)
  manifest_file_name    = try(each.value.manifest_file_name, null)
}
