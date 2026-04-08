variable "app_installers" {
  description = "Jamf Pro App Installer deployments keyed by stable internal key."
  type = map(object({
    app_title_name                     = string
    deployment_type                    = string
    enabled                            = bool
    name                               = string
    smart_group_id                     = string
    update_behavior                    = string
    category_id                        = optional(string)
    install_predefined_config_profiles = optional(bool)
    notification_settings = optional(object({
      complete_message      = optional(string)
      deadline              = optional(number)
      deadline_message      = optional(string)
      notification_interval = optional(number)
      notification_message  = optional(string)
      quit_delay            = optional(number)
      relaunch              = optional(bool)
      suppress              = optional(bool)
    }))
    self_service_settings = optional(object({
      categories = optional(list(object({
        featured = optional(bool)
        id       = string
      })))
      description                    = optional(string)
      force_view_description         = optional(bool)
      include_in_compliance_category = optional(bool)
      include_in_featured_category   = optional(bool)
    }))
    site_id                     = optional(string)
    trigger_admin_notifications = optional(bool)
  }))
  default = {}

  validation {
    condition = alltrue([
      for installer in values(var.app_installers) :
      trimspace(installer.name) != "" &&
      trimspace(installer.app_title_name) != "" &&
      trimspace(installer.deployment_type) != "" &&
      trimspace(installer.smart_group_id) != "" &&
      trimspace(installer.update_behavior) != ""
    ])
    error_message = "app_installers entries must include non-empty name, app_title_name, deployment_type, smart_group_id, and update_behavior."
  }
}
