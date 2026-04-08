variable "policies" {
  description = "Jamf Pro computer policies keyed by stable internal key."
  type = map(object({
    name                          = string
    enabled                       = optional(bool)
    category_id                   = optional(number)
    frequency                     = optional(string)
    network_requirements          = optional(string)
    notify_on_each_failed_retry   = optional(bool)
    offline                       = optional(bool)
    package_distribution_point    = optional(string)
    retry_attempts                = optional(number)
    retry_event                   = optional(string)
    site_id                       = optional(number)
    target_drive                  = optional(string)
    trigger_checkin               = optional(bool)
    trigger_enrollment_complete   = optional(bool)
    trigger_login                 = optional(bool)
    trigger_network_state_changed = optional(bool)
    trigger_other                 = optional(string)
    trigger_startup               = optional(bool)
    scope = object({
      all_computers      = optional(bool)
      all_jss_users      = optional(bool)
      building_ids       = optional(set(number))
      computer_group_ids = optional(set(number))
      computer_ids       = optional(set(number))
      department_ids     = optional(set(number))
      jss_user_group_ids = optional(set(number))
      jss_user_ids       = optional(set(number))
      exclusions = optional(object({
        building_ids                         = optional(set(number))
        computer_group_ids                   = optional(set(number))
        computer_ids                         = optional(set(number))
        department_ids                       = optional(set(number))
        directory_service_or_local_usernames = optional(set(string))
        directory_service_usergroup_names    = optional(set(string))
        ibeacon_ids                          = optional(set(number))
        jss_user_group_ids                   = optional(set(number))
        jss_user_ids                         = optional(set(number))
        network_segment_ids                  = optional(set(number))
      }))
      limitations = optional(object({
        directory_service_or_local_usernames = optional(set(string))
        directory_service_usergroup_names    = optional(set(string))
        ibeacon_ids                          = optional(set(number))
        network_segment_ids                  = optional(set(number))
      }))
    })
    self_service = optional(object({
      feature_on_main_page            = optional(bool)
      force_users_to_view_description = optional(bool)
      install_button_text             = optional(string)
      notification                    = optional(bool)
      notification_message            = optional(string)
      notification_subject            = optional(string)
      notification_type               = optional(string)
      reinstall_button_text           = optional(string)
      self_service_categories = optional(list(object({
        display_in = optional(bool)
        feature_in = optional(bool)
        id         = number
      })))
      self_service_description  = optional(string)
      self_service_display_name = optional(string)
      self_service_icon_id      = optional(number)
      use_for_self_service      = optional(bool)
    }))
    payloads = object({
      files_processes = optional(object({
        delete_file            = optional(bool)
        kill_process           = optional(bool)
        locate_file            = optional(string)
        run_command            = optional(string)
        search_by_path         = optional(string)
        search_for_process     = optional(string)
        spotlight_search       = optional(string)
        update_locate_database = optional(bool)
      }))
      maintenance = optional(object({
        byhost                      = optional(bool)
        heal                        = optional(bool)
        install_all_cached_packages = optional(bool)
        permissions                 = optional(bool)
        prebindings                 = optional(bool)
        recon                       = optional(bool)
        reset_name                  = optional(bool)
        system_cache                = optional(bool)
        user_cache                  = optional(bool)
        verify                      = optional(bool)
      }))
      packages = optional(object({
        distribution_point = optional(string)
        packages = list(object({
          action                      = optional(string)
          fill_existing_user_template = optional(bool)
          fill_user_template          = optional(bool)
          id                          = number
        }))
      }))
      reboot = optional(object({
        file_vault_2_reboot            = optional(bool)
        message                        = optional(string)
        minutes_until_reboot           = optional(number)
        no_user_logged_in              = optional(string)
        specify_startup                = optional(string)
        start_reboot_timer_immediately = optional(bool)
        startup_disk                   = optional(string)
        user_logged_in                 = optional(string)
      }))
      scripts = optional(list(object({
        id          = string
        parameter10 = optional(string)
        parameter11 = optional(string)
        parameter4  = optional(string)
        parameter5  = optional(string)
        parameter6  = optional(string)
        parameter7  = optional(string)
        parameter8  = optional(string)
        parameter9  = optional(string)
        priority    = optional(string)
      })))
      user_interaction = optional(object({
        allow_deferral_minutes   = optional(number)
        allow_deferral_until_utc = optional(string)
        allow_users_to_defer     = optional(bool)
        message_finish           = optional(string)
        message_start            = optional(string)
      }))
    })
  }))
  default = {}

  validation {
    condition = alltrue([
      for policy in values(var.policies) : trimspace(policy.name) != ""
    ])
    error_message = "policies entries must have a non-empty name."
  }
}
