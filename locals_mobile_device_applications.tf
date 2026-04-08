locals {
  mobile_device_application_catalogs = merge(
    merge({}, [
      for relative_path in sort(fileset(path.module, "catalog/mobile-device/shared/applications/*.yaml")) : {
        for key, application in try(yamldecode(file("${path.module}/${relative_path}")).applications, {}) :
        key => application
      }
    ]...),
    merge({}, [
      for workflow_key, catalog in local.mobile_device_workflow_catalogs : {
        for key, application in try(catalog.applications, {}) :
        key => merge(application, {
          managed = try(application.managed, try(catalog.workflow.status, "") != "scaffold_only")
        })
      }
    ]...)
  )

  mobile_device_applications = merge({}, [
    for key, application in local.mobile_device_application_catalogs : try(application.managed, true) ? {
      (key) = {
        bundle_id            = trimspace(application.bundle_id)
        display_name         = trimspace(application.display_name)
        name                 = trimspace(application.name)
        version              = trimspace(application.version)
        allow_user_to_delete = try(application.allow_user_to_delete, null)
        app_configuration = try(application.app_configuration, null) == null ? null : {
          preferences = try(trimspace(application.app_configuration.preferences), null)
        }
        category_id                            = try(application.category_key, null) == null ? null : tonumber(module.categories.ids_by_key[trimspace(application.category_key)])
        deploy_as_managed_app                  = try(application.deploy_as_managed_app, null)
        deploy_automatically                   = try(application.deploy_automatically, null)
        external_url                           = try(trimspace(application.external_url), null)
        free                                   = try(application.free, null)
        host_externally                        = try(application.host_externally, null)
        internal_app                           = try(application.internal_app, null)
        itunes_country_region                  = try(trimspace(application.itunes_country_region), null)
        itunes_store_url                       = try(trimspace(application.itunes_store_url), null)
        itunes_sync_time                       = try(tonumber(application.itunes_sync_time), null)
        keep_app_updated_on_devices            = try(application.keep_app_updated_on_devices, null)
        keep_description_and_icon_up_to_date   = try(application.keep_description_and_icon_up_to_date, null)
        make_available_after_install           = try(application.make_available_after_install, null)
        mobile_device_provisioning_profile     = try(tonumber(application.mobile_device_provisioning_profile), null)
        prevent_backup_of_app_data             = try(application.prevent_backup_of_app_data, null)
        remove_app_when_mdm_profile_is_removed = try(application.remove_app_when_mdm_profile_is_removed, null)
        require_network_tethered               = try(application.require_network_tethered, null)
        self_service = try(application.self_service, null) == null ? null : {
          feature_on_main_page             = try(application.self_service.feature_on_main_page, null)
          notification                     = try(application.self_service.notification, null)
          notification_message             = try(trimspace(application.self_service.notification_message), null)
          notification_subject             = try(trimspace(application.self_service.notification_subject), null)
          self_service_description         = try(trimspace(application.self_service.self_service_description), null)
          self_service_icon_id             = try(tonumber(application.self_service.self_service_icon_id), null)
          self_service_install_button_text = try(trimspace(application.self_service.self_service_install_button_text), null)
        }
        site_id              = try(tonumber(application.site_id), null)
        take_over_management = try(application.take_over_management, null)
        vpp = try(application.vpp, null) == null ? null : {
          assign_vpp_device_based_licenses = try(application.vpp.assign_vpp_device_based_licenses, null)
          vpp_admin_account_id             = try(tonumber(application.vpp.vpp_admin_account_id), null)
        }
        scope = {
          all_jss_users           = try(application.scope.all_jss_users, null)
          all_mobile_devices      = try(application.scope.all_mobile_devices, null)
          building_ids            = toset([for id in try(application.scope.building_ids, []) : tonumber(id)])
          department_ids          = toset([for id in try(application.scope.department_ids, []) : tonumber(id)])
          jss_user_group_ids      = toset([for group_key in try(application.scope.user_group_keys, []) : tonumber(module.user_groups.ids_by_key[trimspace(group_key)])])
          jss_user_ids            = toset([for id in try(application.scope.jss_user_ids, []) : tonumber(id)])
          mobile_device_group_ids = toset(concat([for group_key in try(application.scope.mobile_device_group_keys, []) : tonumber(module.mobile_device_groups.ids_by_key[trimspace(group_key)])], [for group_key in try(application.scope.smart_group_keys, []) : tonumber(module.mobile_device_groups.ids_by_key[trimspace(group_key)])], [for group_key in try(application.scope.static_group_keys, []) : tonumber(module.mobile_device_groups.ids_by_key[trimspace(group_key)])]))
          mobile_device_ids       = toset([for id in try(application.scope.mobile_device_ids, []) : tonumber(id)])
          exclusions = try(application.scope.exclusions, null) == null ? null : {
            building_ids                         = toset([for id in try(application.scope.exclusions.building_ids, []) : tonumber(id)])
            department_ids                       = toset([for id in try(application.scope.exclusions.department_ids, []) : tonumber(id)])
            directory_service_or_local_usernames = toset([for value in try(application.scope.exclusions.directory_service_or_local_usernames, []) : trimspace(value)])
            directory_service_usergroup_names    = toset([for value in try(application.scope.exclusions.directory_service_usergroup_names, []) : trimspace(value)])
            ibeacon_ids                          = toset([for id in try(application.scope.exclusions.ibeacon_ids, []) : tonumber(id)])
            jss_user_group_ids                   = toset([for group_key in try(application.scope.exclusions.user_group_keys, []) : tonumber(module.user_groups.ids_by_key[trimspace(group_key)])])
            jss_user_ids                         = toset([for id in try(application.scope.exclusions.jss_user_ids, []) : tonumber(id)])
            mobile_device_group_ids              = toset(concat([for group_key in try(application.scope.exclusions.mobile_device_group_keys, []) : tonumber(module.mobile_device_groups.ids_by_key[trimspace(group_key)])], [for group_key in try(application.scope.exclusions.smart_group_keys, []) : tonumber(module.mobile_device_groups.ids_by_key[trimspace(group_key)])], [for group_key in try(application.scope.exclusions.static_group_keys, []) : tonumber(module.mobile_device_groups.ids_by_key[trimspace(group_key)])]))
            mobile_device_ids                    = toset([for id in try(application.scope.exclusions.mobile_device_ids, []) : tonumber(id)])
            network_segment_ids                  = toset([for id in try(application.scope.exclusions.network_segment_ids, []) : tonumber(id)])
          }
          limitations = try(application.scope.limitations, null) == null ? null : {
            directory_service_or_local_usernames = toset([for value in try(application.scope.limitations.directory_service_or_local_usernames, []) : trimspace(value)])
            directory_service_usergroup_names    = toset([for value in try(application.scope.limitations.directory_service_usergroup_names, []) : trimspace(value)])
            ibeacon_ids                          = toset([for id in try(application.scope.limitations.ibeacon_ids, []) : tonumber(id)])
            network_segment_ids                  = toset([for id in try(application.scope.limitations.network_segment_ids, []) : tonumber(id)])
          }
        }
      }
    } : {}
  ]...)
}
