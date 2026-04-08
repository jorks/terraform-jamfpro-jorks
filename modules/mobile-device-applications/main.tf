resource "jamfpro_mobile_device_application" "this" {
  for_each = var.applications

  bundle_id                              = each.value.bundle_id
  display_name                           = each.value.display_name
  name                                   = each.value.name
  version                                = each.value.version
  allow_user_to_delete                   = try(each.value.allow_user_to_delete, null)
  category_id                            = try(each.value.category_id, null)
  deploy_as_managed_app                  = try(each.value.deploy_as_managed_app, null)
  deploy_automatically                   = try(each.value.deploy_automatically, null)
  external_url                           = try(each.value.external_url, null)
  free                                   = try(each.value.free, null)
  host_externally                        = try(each.value.host_externally, null)
  internal_app                           = try(each.value.internal_app, null)
  itunes_country_region                  = try(each.value.itunes_country_region, null)
  itunes_store_url                       = try(each.value.itunes_store_url, null)
  itunes_sync_time                       = try(each.value.itunes_sync_time, null)
  keep_app_updated_on_devices            = try(each.value.keep_app_updated_on_devices, null)
  keep_description_and_icon_up_to_date   = try(each.value.keep_description_and_icon_up_to_date, null)
  make_available_after_install           = try(each.value.make_available_after_install, null)
  mobile_device_provisioning_profile     = try(each.value.mobile_device_provisioning_profile, null)
  prevent_backup_of_app_data             = try(each.value.prevent_backup_of_app_data, null)
  remove_app_when_mdm_profile_is_removed = try(each.value.remove_app_when_mdm_profile_is_removed, null)
  require_network_tethered               = try(each.value.require_network_tethered, null)
  site_id                                = try(each.value.site_id, null)
  take_over_management                   = try(each.value.take_over_management, null)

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

  dynamic "app_configuration" {
    for_each = try(each.value.app_configuration, null) == null ? [] : [each.value.app_configuration]

    content {
      preferences = try(app_configuration.value.preferences, null)
    }
  }

  dynamic "self_service" {
    for_each = try(each.value.self_service, null) == null ? [] : [each.value.self_service]

    content {
      feature_on_main_page             = try(self_service.value.feature_on_main_page, null)
      notification                     = try(self_service.value.notification, null)
      notification_message             = try(self_service.value.notification_message, null)
      notification_subject             = try(self_service.value.notification_subject, null)
      self_service_description         = try(self_service.value.self_service_description, null)
      self_service_install_button_text = try(self_service.value.self_service_install_button_text, null)

      dynamic "self_service_icon" {
        for_each = try(self_service.value.self_service_icon_id, null) == null ? [] : [self_service.value.self_service_icon_id]

        content {
          id = self_service_icon.value
        }
      }
    }
  }

  dynamic "vpp" {
    for_each = try(each.value.vpp, null) == null ? [] : [each.value.vpp]

    content {
      assign_vpp_device_based_licenses = try(vpp.value.assign_vpp_device_based_licenses, null)
      vpp_admin_account_id             = try(vpp.value.vpp_admin_account_id, null)
    }
  }
}
