resource "jamfpro_policy" "this" {
  for_each = var.policies

  name                          = each.value.name
  enabled                       = try(each.value.enabled, false)
  category_id                   = try(each.value.category_id, null)
  frequency                     = try(each.value.frequency, null)
  network_requirements          = try(each.value.network_requirements, null)
  notify_on_each_failed_retry   = try(each.value.notify_on_each_failed_retry, null)
  offline                       = try(each.value.offline, null)
  package_distribution_point    = try(each.value.package_distribution_point, null)
  retry_attempts                = try(each.value.retry_attempts, null)
  retry_event                   = try(each.value.retry_event, null)
  site_id                       = try(each.value.site_id, null)
  target_drive                  = try(each.value.target_drive, null)
  trigger_checkin               = try(each.value.trigger_checkin, null)
  trigger_enrollment_complete   = try(each.value.trigger_enrollment_complete, null)
  trigger_login                 = try(each.value.trigger_login, null)
  trigger_network_state_changed = try(each.value.trigger_network_state_changed, null)
  trigger_other                 = try(each.value.trigger_other, null)
  trigger_startup               = try(each.value.trigger_startup, null)

  scope {
    all_computers      = try(each.value.scope.all_computers, null)
    all_jss_users      = try(each.value.scope.all_jss_users, null)
    building_ids       = try(each.value.scope.building_ids, null)
    computer_group_ids = try(each.value.scope.computer_group_ids, null)
    computer_ids       = try(each.value.scope.computer_ids, null)
    department_ids     = try(each.value.scope.department_ids, null)
    jss_user_group_ids = try(each.value.scope.jss_user_group_ids, null)
    jss_user_ids       = try(each.value.scope.jss_user_ids, null)

    dynamic "exclusions" {
      for_each = try(each.value.scope.exclusions, null) == null ? [] : [each.value.scope.exclusions]

      content {
        building_ids                         = try(exclusions.value.building_ids, null)
        computer_group_ids                   = try(exclusions.value.computer_group_ids, null)
        computer_ids                         = try(exclusions.value.computer_ids, null)
        department_ids                       = try(exclusions.value.department_ids, null)
        directory_service_or_local_usernames = try(exclusions.value.directory_service_or_local_usernames, null)
        directory_service_usergroup_names    = try(exclusions.value.directory_service_usergroup_names, null)
        ibeacon_ids                          = try(exclusions.value.ibeacon_ids, null)
        jss_user_group_ids                   = try(exclusions.value.jss_user_group_ids, null)
        jss_user_ids                         = try(exclusions.value.jss_user_ids, null)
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

  dynamic "self_service" {
    for_each = try(each.value.self_service, null) == null ? [] : [each.value.self_service]

    content {
      feature_on_main_page            = try(self_service.value.feature_on_main_page, null)
      force_users_to_view_description = try(self_service.value.force_users_to_view_description, null)
      install_button_text             = try(self_service.value.install_button_text, null)
      notification                    = try(self_service.value.notification, null)
      notification_message            = try(self_service.value.notification_message, null)
      notification_subject            = try(self_service.value.notification_subject, null)
      notification_type               = try(self_service.value.notification_type, null)
      reinstall_button_text           = try(self_service.value.reinstall_button_text, null)
      self_service_description        = try(self_service.value.self_service_description, null)
      self_service_display_name       = try(self_service.value.self_service_display_name, null)
      self_service_icon_id            = try(self_service.value.self_service_icon_id, null)
      use_for_self_service            = try(self_service.value.use_for_self_service, null)

      dynamic "self_service_category" {
        for_each = try(self_service.value.self_service_categories, [])

        content {
          id         = self_service_category.value.id
          display_in = try(self_service_category.value.display_in, null)
          feature_in = try(self_service_category.value.feature_in, null)
        }
      }
    }
  }

  payloads {
    dynamic "files_processes" {
      for_each = try(each.value.payloads.files_processes, null) == null ? [] : [each.value.payloads.files_processes]

      content {
        delete_file            = try(files_processes.value.delete_file, null)
        kill_process           = try(files_processes.value.kill_process, null)
        locate_file            = try(files_processes.value.locate_file, null)
        run_command            = try(files_processes.value.run_command, null)
        search_by_path         = try(files_processes.value.search_by_path, null)
        search_for_process     = try(files_processes.value.search_for_process, null)
        spotlight_search       = try(files_processes.value.spotlight_search, null)
        update_locate_database = try(files_processes.value.update_locate_database, null)
      }
    }

    dynamic "maintenance" {
      for_each = try(each.value.payloads.maintenance, null) == null ? [] : [each.value.payloads.maintenance]

      content {
        byhost                      = try(maintenance.value.byhost, null)
        heal                        = try(maintenance.value.heal, null)
        install_all_cached_packages = try(maintenance.value.install_all_cached_packages, null)
        permissions                 = try(maintenance.value.permissions, null)
        prebindings                 = try(maintenance.value.prebindings, null)
        recon                       = try(maintenance.value.recon, null)
        reset_name                  = try(maintenance.value.reset_name, null)
        system_cache                = try(maintenance.value.system_cache, null)
        user_cache                  = try(maintenance.value.user_cache, null)
        verify                      = try(maintenance.value.verify, null)
      }
    }

    dynamic "packages" {
      for_each = try(each.value.payloads.packages, null) == null ? [] : [each.value.payloads.packages]

      content {
        distribution_point = try(packages.value.distribution_point, null)

        dynamic "package" {
          for_each = try(packages.value.packages, [])

          content {
            id                          = package.value.id
            action                      = try(package.value.action, null)
            fill_existing_user_template = try(package.value.fill_existing_user_template, null)
            fill_user_template          = try(package.value.fill_user_template, null)
          }
        }
      }
    }

    dynamic "reboot" {
      for_each = try(each.value.payloads.reboot, null) == null ? [] : [each.value.payloads.reboot]

      content {
        file_vault_2_reboot            = try(reboot.value.file_vault_2_reboot, null)
        message                        = try(reboot.value.message, null)
        minutes_until_reboot           = try(reboot.value.minutes_until_reboot, null)
        no_user_logged_in              = try(reboot.value.no_user_logged_in, null)
        specify_startup                = try(reboot.value.specify_startup, null)
        start_reboot_timer_immediately = try(reboot.value.start_reboot_timer_immediately, null)
        startup_disk                   = try(reboot.value.startup_disk, null)
        user_logged_in                 = try(reboot.value.user_logged_in, null)
      }
    }

    dynamic "scripts" {
      for_each = try(each.value.payloads.scripts, [])

      content {
        id          = scripts.value.id
        parameter10 = try(scripts.value.parameter10, null)
        parameter11 = try(scripts.value.parameter11, null)
        parameter4  = try(scripts.value.parameter4, null)
        parameter5  = try(scripts.value.parameter5, null)
        parameter6  = try(scripts.value.parameter6, null)
        parameter7  = try(scripts.value.parameter7, null)
        parameter8  = try(scripts.value.parameter8, null)
        parameter9  = try(scripts.value.parameter9, null)
        priority    = try(scripts.value.priority, null)
      }
    }

    dynamic "user_interaction" {
      for_each = try(each.value.payloads.user_interaction, null) == null ? [] : [each.value.payloads.user_interaction]

      content {
        allow_deferral_minutes   = try(user_interaction.value.allow_deferral_minutes, null)
        allow_deferral_until_utc = try(user_interaction.value.allow_deferral_until_utc, null)
        allow_users_to_defer     = try(user_interaction.value.allow_users_to_defer, null)
        message_finish           = try(user_interaction.value.message_finish, null)
        message_start            = try(user_interaction.value.message_start, null)
      }
    }
  }
}
