variable "applications" {
  description = "Jamf Pro mobile device applications keyed by stable internal key."
  type = map(object({
    bundle_id    = string
    display_name = string
    name         = string
    scope = object({
      all_jss_users           = optional(bool)
      all_mobile_devices      = optional(bool)
      building_ids            = optional(set(number))
      department_ids          = optional(set(number))
      jss_user_group_ids      = optional(set(number))
      jss_user_ids            = optional(set(number))
      mobile_device_group_ids = optional(set(number))
      mobile_device_ids       = optional(set(number))
      exclusions = optional(object({
        building_ids                         = optional(set(number))
        department_ids                       = optional(set(number))
        directory_service_or_local_usernames = optional(set(string))
        directory_service_usergroup_names    = optional(set(string))
        ibeacon_ids                          = optional(set(number))
        jss_user_group_ids                   = optional(set(number))
        jss_user_ids                         = optional(set(number))
        mobile_device_group_ids              = optional(set(number))
        mobile_device_ids                    = optional(set(number))
        network_segment_ids                  = optional(set(number))
      }))
      limitations = optional(object({
        directory_service_or_local_usernames = optional(set(string))
        directory_service_usergroup_names    = optional(set(string))
        ibeacon_ids                          = optional(set(number))
        network_segment_ids                  = optional(set(number))
      }))
    })
    version                                = string
    allow_user_to_delete                   = optional(bool)
    app_configuration                      = optional(object({ preferences = optional(string) }))
    category_id                            = optional(number)
    deploy_as_managed_app                  = optional(bool)
    deploy_automatically                   = optional(bool)
    external_url                           = optional(string)
    free                                   = optional(bool)
    host_externally                        = optional(bool)
    internal_app                           = optional(bool)
    itunes_country_region                  = optional(string)
    itunes_store_url                       = optional(string)
    itunes_sync_time                       = optional(number)
    keep_app_updated_on_devices            = optional(bool)
    keep_description_and_icon_up_to_date   = optional(bool)
    make_available_after_install           = optional(bool)
    mobile_device_provisioning_profile     = optional(number)
    prevent_backup_of_app_data             = optional(bool)
    remove_app_when_mdm_profile_is_removed = optional(bool)
    require_network_tethered               = optional(bool)
    self_service = optional(object({
      feature_on_main_page             = optional(bool)
      notification                     = optional(bool)
      notification_message             = optional(string)
      notification_subject             = optional(string)
      self_service_description         = optional(string)
      self_service_icon_id             = optional(number)
      self_service_install_button_text = optional(string)
    }))
    site_id              = optional(number)
    take_over_management = optional(bool)
    vpp = optional(object({
      assign_vpp_device_based_licenses = optional(bool)
      vpp_admin_account_id             = optional(number)
    }))
  }))
  default = {}

  validation {
    condition = alltrue([
      for application in values(var.applications) :
      trimspace(application.name) != "" &&
      trimspace(application.display_name) != "" &&
      trimspace(application.bundle_id) != "" &&
      trimspace(application.version) != ""
    ])
    error_message = "applications entries must include non-empty name, display_name, bundle_id, and version."
  }
}
