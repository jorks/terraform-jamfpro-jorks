resource "jamfpro_mobile_device_configuration_profile_plist" "this" {
  for_each = var.configuration_profiles

  name                              = each.value.name
  payloads                          = each.value.payloads
  category_id                       = try(each.value.category_id, null)
  deployment_method                 = try(each.value.deployment_method, null)
  description                       = try(each.value.description, null)
  level                             = try(each.value.level, null)
  payload_validate                  = try(each.value.payload_validate, null)
  redeploy_days_before_cert_expires = try(each.value.redeploy_days_before_cert_expires, null)
  redeploy_on_update                = try(each.value.redeploy_on_update, null)
  site_id                           = try(each.value.site_id, null)

  scope {
    all_jss_users           = try(each.value.scope.all_jss_users, null)
    all_mobile_devices      = try(each.value.scope.all_mobile_devices, null)
    building_ids            = try(each.value.scope.building_ids, null)
    department_ids          = try(each.value.scope.department_ids, null)
    jss_user_group_ids      = try(each.value.scope.jss_user_group_ids, null)
    jss_user_ids            = try(each.value.scope.jss_user_ids, null)
    mobile_device_group_ids = try(each.value.scope.mobile_device_group_ids, null)
    mobile_device_ids       = try(each.value.scope.mobile_device_ids, null)

    dynamic "exclusions" {
      for_each = try(each.value.scope.exclusions, null) == null ? [] : [each.value.scope.exclusions]

      content {
        building_ids                         = try(exclusions.value.building_ids, null)
        department_ids                       = try(exclusions.value.department_ids, null)
        directory_service_or_local_usernames = try(exclusions.value.directory_service_or_local_usernames, null)
        directory_service_usergroup_names    = try(exclusions.value.directory_service_usergroup_names, null)
        ibeacon_ids                          = try(exclusions.value.ibeacon_ids, null)
        jss_user_group_ids                   = try(exclusions.value.jss_user_group_ids, null)
        jss_user_ids                         = try(exclusions.value.jss_user_ids, null)
        mobile_device_group_ids              = try(exclusions.value.mobile_device_group_ids, null)
        mobile_device_ids                    = try(exclusions.value.mobile_device_ids, null)
        network_segment_ids                  = try(exclusions.value.network_segment_ids, null)
      }
    }

    dynamic "limitations" {
      for_each = try(each.value.scope.limitations, null) == null ? [] : [each.value.scope.limitations]

      content {
        directory_service_or_local_usernames = try(limitations.value.directory_service_or_local_usernames, null)
        directory_service_usergroup_names    = try(limitations.value.directory_service_usergroup_names, null)
        ibeacon_ids                          = try(limitations.value.ibeacon_ids, null)
        network_segment_ids                  = try(limitations.value.network_segment_ids, null)
      }
    }
  }
}
