locals {
  computer_policy_catalogs = merge(
    merge({}, [
      for relative_path in sort(fileset(path.module, "catalog/computer/shared/policies/*.yaml")) : {
        for key, policy in try(yamldecode(file("${path.module}/${relative_path}")).policies, {}) :
        key => policy
      }
    ]...),
    merge({}, [
      for workflow_key, catalog in local.computer_workflow_catalogs : {
        for key, policy in try(catalog.policies, {}) :
        key => merge(policy, {
          managed = try(policy.managed, try(catalog.workflow.status, "") != "scaffold_only")
        })
      }
    ]...)
  )

  computer_policies = merge({}, [
    for key, policy in local.computer_policy_catalogs : try(policy.managed, true) ? {
      (key) = {
        name                          = trimspace(policy.name)
        enabled                       = try(policy.enabled, false)
        category_id                   = try(policy.category_key, null) == null ? null : tonumber(module.categories.ids_by_key[trimspace(policy.category_key)])
        frequency                     = try(trimspace(policy.frequency), null)
        network_requirements          = try(trimspace(policy.network_requirements), null)
        notify_on_each_failed_retry   = try(policy.notify_on_each_failed_retry, null)
        offline                       = try(policy.offline, null)
        package_distribution_point    = try(trimspace(policy.package_distribution_point), null)
        retry_attempts                = try(tonumber(policy.retry_attempts), null)
        retry_event                   = try(trimspace(policy.retry_event), null)
        site_id                       = try(tonumber(policy.site_id), null)
        target_drive                  = try(trimspace(policy.target_drive), null)
        trigger_checkin               = try(policy.trigger_checkin, null)
        trigger_enrollment_complete   = try(policy.trigger_enrollment_complete, null)
        trigger_login                 = try(policy.trigger_login, null)
        trigger_network_state_changed = try(policy.trigger_network_state_changed, null)
        trigger_other                 = try(trimspace(policy.trigger_other), null)
        trigger_startup               = try(policy.trigger_startup, null)
        scope = {
          all_computers = try(policy.scope.all_computers, null)
          all_jss_users = try(policy.scope.all_jss_users, null)
          building_ids  = toset([for id in try(policy.scope.building_ids, []) : tonumber(id)])
          computer_group_ids = toset(concat(
            [for group_key in try(policy.scope.computer_group_keys, []) : tonumber(module.computer_groups.ids_by_key[trimspace(group_key)])],
            [for group_key in try(policy.scope.smart_group_keys, []) : tonumber(module.computer_groups.ids_by_key[trimspace(group_key)])],
            [for group_key in try(policy.scope.static_group_keys, []) : tonumber(module.computer_groups.ids_by_key[trimspace(group_key)])]
          ))
          computer_ids       = toset([for id in try(policy.scope.computer_ids, []) : tonumber(id)])
          department_ids     = toset([for id in try(policy.scope.department_ids, []) : tonumber(id)])
          jss_user_group_ids = toset([for group_key in try(policy.scope.user_group_keys, []) : tonumber(module.user_groups.ids_by_key[trimspace(group_key)])])
          jss_user_ids       = toset([for id in try(policy.scope.jss_user_ids, []) : tonumber(id)])
          exclusions = try(policy.scope.exclusions, null) == null ? null : {
            building_ids                         = toset([for id in try(policy.scope.exclusions.building_ids, []) : tonumber(id)])
            computer_group_ids                   = toset(concat([for group_key in try(policy.scope.exclusions.computer_group_keys, []) : tonumber(module.computer_groups.ids_by_key[trimspace(group_key)])], [for group_key in try(policy.scope.exclusions.smart_group_keys, []) : tonumber(module.computer_groups.ids_by_key[trimspace(group_key)])], [for group_key in try(policy.scope.exclusions.static_group_keys, []) : tonumber(module.computer_groups.ids_by_key[trimspace(group_key)])]))
            computer_ids                         = toset([for id in try(policy.scope.exclusions.computer_ids, []) : tonumber(id)])
            department_ids                       = toset([for id in try(policy.scope.exclusions.department_ids, []) : tonumber(id)])
            directory_service_or_local_usernames = toset([for value in try(policy.scope.exclusions.directory_service_or_local_usernames, []) : trimspace(value)])
            directory_service_usergroup_names    = toset([for value in try(policy.scope.exclusions.directory_service_usergroup_names, []) : trimspace(value)])
            ibeacon_ids                          = toset([for id in try(policy.scope.exclusions.ibeacon_ids, []) : tonumber(id)])
            jss_user_group_ids                   = toset([for group_key in try(policy.scope.exclusions.user_group_keys, []) : tonumber(module.user_groups.ids_by_key[trimspace(group_key)])])
            jss_user_ids                         = toset([for id in try(policy.scope.exclusions.jss_user_ids, []) : tonumber(id)])
            network_segment_ids                  = toset([for id in try(policy.scope.exclusions.network_segment_ids, []) : tonumber(id)])
          }
          limitations = try(policy.scope.limitations, null) == null ? null : {
            directory_service_or_local_usernames = toset([for value in try(policy.scope.limitations.directory_service_or_local_usernames, []) : trimspace(value)])
            directory_service_usergroup_names    = toset([for value in try(policy.scope.limitations.directory_service_usergroup_names, []) : trimspace(value)])
            ibeacon_ids                          = toset([for id in try(policy.scope.limitations.ibeacon_ids, []) : tonumber(id)])
            network_segment_ids                  = toset([for id in try(policy.scope.limitations.network_segment_ids, []) : tonumber(id)])
          }
        }
        self_service = try(policy.self_service, null) == null ? null : {
          feature_on_main_page            = try(policy.self_service.feature_on_main_page, null)
          force_users_to_view_description = try(policy.self_service.force_users_to_view_description, null)
          install_button_text             = try(trimspace(policy.self_service.install_button_text), null)
          notification                    = try(policy.self_service.notification, null)
          notification_message            = try(trimspace(policy.self_service.notification_message), null)
          notification_subject            = try(trimspace(policy.self_service.notification_subject), null)
          notification_type               = try(trimspace(policy.self_service.notification_type), null)
          reinstall_button_text           = try(trimspace(policy.self_service.reinstall_button_text), null)
          self_service_categories = [
            for category in try(policy.self_service.categories, []) : {
              display_in = try(category.display_in, null)
              feature_in = try(category.feature_in, null)
              id         = tonumber(module.categories.ids_by_key[trimspace(category.category_key)])
            }
          ]
          self_service_description  = try(trimspace(policy.self_service.self_service_description), null)
          self_service_display_name = try(trimspace(policy.self_service.self_service_display_name), null)
          self_service_icon_id      = try(tonumber(policy.self_service.self_service_icon_id), null)
          use_for_self_service      = try(policy.self_service.use_for_self_service, null)
        }
        payloads = {
          files_processes = try(policy.payloads.files_processes, null) == null ? null : {
            delete_file            = try(policy.payloads.files_processes.delete_file, null)
            kill_process           = try(policy.payloads.files_processes.kill_process, null)
            locate_file            = try(trimspace(policy.payloads.files_processes.locate_file), null)
            run_command            = try(trimspace(policy.payloads.files_processes.run_command), null)
            search_by_path         = try(trimspace(policy.payloads.files_processes.search_by_path), null)
            search_for_process     = try(trimspace(policy.payloads.files_processes.search_for_process), null)
            spotlight_search       = try(trimspace(policy.payloads.files_processes.spotlight_search), null)
            update_locate_database = try(policy.payloads.files_processes.update_locate_database, null)
          }
          maintenance = try(policy.payloads.maintenance, null) == null ? null : {
            byhost                      = try(policy.payloads.maintenance.byhost, null)
            heal                        = try(policy.payloads.maintenance.heal, null)
            install_all_cached_packages = try(policy.payloads.maintenance.install_all_cached_packages, null)
            permissions                 = try(policy.payloads.maintenance.permissions, null)
            prebindings                 = try(policy.payloads.maintenance.prebindings, null)
            recon                       = try(policy.payloads.maintenance.recon, null)
            reset_name                  = try(policy.payloads.maintenance.reset_name, null)
            system_cache                = try(policy.payloads.maintenance.system_cache, null)
            user_cache                  = try(policy.payloads.maintenance.user_cache, null)
            verify                      = try(policy.payloads.maintenance.verify, null)
          }
          packages = length(try(policy.package_keys, [])) > 0 || try(policy.payloads.packages, null) != null ? {
            distribution_point = try(trimspace(try(policy.payloads.packages.distribution_point, policy.package_distribution_point)), null)
            packages = concat(
              [for package_key in try(policy.package_keys, []) : {
                action                      = "Install"
                fill_existing_user_template = false
                fill_user_template          = false
                id                          = tonumber(module.computer_packages.ids_by_key[trimspace(package_key)])
              }],
              [
                for package in try(policy.payloads.packages.packages, []) : {
                  action                      = try(trimspace(package.action), null)
                  fill_existing_user_template = try(package.fill_existing_user_template, null)
                  fill_user_template          = try(package.fill_user_template, null)
                  id                          = tonumber(module.computer_packages.ids_by_key[trimspace(package.package_key)])
                }
              ]
            )
          } : null
          reboot = try(policy.payloads.reboot, null) == null ? null : {
            file_vault_2_reboot            = try(policy.payloads.reboot.file_vault_2_reboot, null)
            message                        = try(trimspace(policy.payloads.reboot.message), null)
            minutes_until_reboot           = try(tonumber(policy.payloads.reboot.minutes_until_reboot), null)
            no_user_logged_in              = try(trimspace(policy.payloads.reboot.no_user_logged_in), null)
            specify_startup                = try(trimspace(policy.payloads.reboot.specify_startup), null)
            start_reboot_timer_immediately = try(policy.payloads.reboot.start_reboot_timer_immediately, null)
            startup_disk                   = try(trimspace(policy.payloads.reboot.startup_disk), null)
            user_logged_in                 = try(trimspace(policy.payloads.reboot.user_logged_in), null)
          }
          scripts = concat(
            [
              for script_key in try(policy.script_keys, []) : {
                id          = module.computer_scripts.ids_by_key[trimspace(script_key)]
                parameter10 = null
                parameter11 = null
                parameter4  = null
                parameter5  = null
                parameter6  = null
                parameter7  = null
                parameter8  = null
                parameter9  = null
                priority    = "After"
              }
            ],
            [
              for script in try(policy.payloads.scripts, []) : {
                id          = module.computer_scripts.ids_by_key[trimspace(script.script_key)]
                parameter10 = try(trimspace(script.parameter10), null)
                parameter11 = try(trimspace(script.parameter11), null)
                parameter4  = try(trimspace(script.parameter4), null)
                parameter5  = try(trimspace(script.parameter5), null)
                parameter6  = try(trimspace(script.parameter6), null)
                parameter7  = try(trimspace(script.parameter7), null)
                parameter8  = try(trimspace(script.parameter8), null)
                parameter9  = try(trimspace(script.parameter9), null)
                priority    = try(trimspace(script.priority), null)
              }
            ]
          )
          user_interaction = try(policy.payloads.user_interaction, null) == null ? null : {
            allow_deferral_minutes   = try(tonumber(policy.payloads.user_interaction.allow_deferral_minutes), null)
            allow_deferral_until_utc = try(trimspace(policy.payloads.user_interaction.allow_deferral_until_utc), null)
            allow_users_to_defer     = try(policy.payloads.user_interaction.allow_users_to_defer, null)
            message_finish           = try(trimspace(policy.payloads.user_interaction.message_finish), null)
            message_start            = try(trimspace(policy.payloads.user_interaction.message_start), null)
          }
        }
      }
    } : {}
  ]...)
}
