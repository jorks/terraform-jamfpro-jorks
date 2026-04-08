variable "configuration_profiles" {
  description = "Jamf Pro mobile device configuration profiles keyed by stable internal key."
  type = map(object({
    name     = string
    payloads = string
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
    category_id                       = optional(number)
    deployment_method                 = optional(string)
    description                       = optional(string)
    level                             = optional(string)
    payload_validate                  = optional(bool)
    redeploy_days_before_cert_expires = optional(number)
    redeploy_on_update                = optional(string)
    site_id                           = optional(number)
  }))
  default = {}

  validation {
    condition = alltrue([
      for profile in values(var.configuration_profiles) :
      trimspace(profile.name) != "" &&
      trimspace(profile.payloads) != ""
    ])
    error_message = "configuration_profiles entries must include a non-empty name and payloads."
  }
}
