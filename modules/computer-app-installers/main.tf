resource "jamfpro_app_installer" "this" {
  for_each = var.app_installers

  app_title_name                     = each.value.app_title_name
  deployment_type                    = each.value.deployment_type
  enabled                            = each.value.enabled
  name                               = each.value.name
  smart_group_id                     = each.value.smart_group_id
  update_behavior                    = each.value.update_behavior
  category_id                        = try(each.value.category_id, null)
  install_predefined_config_profiles = try(each.value.install_predefined_config_profiles, null)
  site_id                            = try(each.value.site_id, null)
  trigger_admin_notifications        = try(each.value.trigger_admin_notifications, null)

  dynamic "notification_settings" {
    for_each = try(each.value.notification_settings, null) == null ? [] : [each.value.notification_settings]

    content {
      complete_message      = try(notification_settings.value.complete_message, null)
      deadline              = try(notification_settings.value.deadline, null)
      deadline_message      = try(notification_settings.value.deadline_message, null)
      notification_interval = try(notification_settings.value.notification_interval, null)
      notification_message  = try(notification_settings.value.notification_message, null)
      quit_delay            = try(notification_settings.value.quit_delay, null)
      relaunch              = try(notification_settings.value.relaunch, null)
      suppress              = try(notification_settings.value.suppress, null)
    }
  }

  dynamic "self_service_settings" {
    for_each = try(each.value.self_service_settings, null) == null ? [] : [each.value.self_service_settings]

    content {
      description                    = try(self_service_settings.value.description, null)
      force_view_description         = try(self_service_settings.value.force_view_description, null)
      include_in_compliance_category = try(self_service_settings.value.include_in_compliance_category, null)
      include_in_featured_category   = try(self_service_settings.value.include_in_featured_category, null)

      dynamic "categories" {
        for_each = try(self_service_settings.value.categories, [])

        content {
          id       = categories.value.id
          featured = try(categories.value.featured, null)
        }
      }
    }
  }
}
