locals {
  computer_app_installer_catalogs = merge({}, [
    for relative_path in sort(fileset(path.module, "catalog/computer/shared/app-installers/*.yaml")) :
    {
      for key, installer in try(yamldecode(file("${path.module}/${relative_path}")).app_installers, {}) :
      key => installer
    }
  ]...)

  computer_app_installers = merge({}, [
    for key, installer in local.computer_app_installer_catalogs : try(installer.managed, true) ? {
      (key) = {
        app_title_name                     = trimspace(installer.app_title_name)
        deployment_type                    = trimspace(installer.deployment_type)
        enabled                            = try(installer.enabled, false)
        name                               = trimspace(installer.name)
        smart_group_id                     = try(trimspace(installer.smart_group_id), null) != null ? trimspace(installer.smart_group_id) : module.computer_groups.smart_ids_by_key[trimspace(installer.smart_group_key)]
        update_behavior                    = trimspace(installer.update_behavior)
        category_id                        = try(installer.category_key, null) == null ? null : tostring(module.categories.ids_by_key[trimspace(installer.category_key)])
        install_predefined_config_profiles = try(installer.install_predefined_config_profiles, null)
        notification_settings = try(installer.notification_settings, null) == null ? null : {
          complete_message      = try(trimspace(installer.notification_settings.complete_message), null)
          deadline              = try(tonumber(installer.notification_settings.deadline), null)
          deadline_message      = try(trimspace(installer.notification_settings.deadline_message), null)
          notification_interval = try(tonumber(installer.notification_settings.notification_interval), null)
          notification_message  = try(trimspace(installer.notification_settings.notification_message), null)
          quit_delay            = try(tonumber(installer.notification_settings.quit_delay), null)
          relaunch              = try(installer.notification_settings.relaunch, null)
          suppress              = try(installer.notification_settings.suppress, null)
        }
        self_service_settings = try(installer.self_service_settings, null) == null ? null : {
          categories = [
            for category in try(installer.self_service_settings.categories, []) : {
              featured = try(category.featured, null)
              id       = try(trimspace(category.category_id), null) != null ? trimspace(category.category_id) : tostring(module.categories.ids_by_key[trimspace(category.category_key)])
            }
          ]
          description                    = try(trimspace(installer.self_service_settings.description), null)
          force_view_description         = try(installer.self_service_settings.force_view_description, null)
          include_in_compliance_category = try(installer.self_service_settings.include_in_compliance_category, null)
          include_in_featured_category   = try(installer.self_service_settings.include_in_featured_category, null)
        }
        site_id                     = try(trimspace(installer.site_id), null)
        trigger_admin_notifications = try(installer.trigger_admin_notifications, null)
      }
    } : {}
  ]...)
}
