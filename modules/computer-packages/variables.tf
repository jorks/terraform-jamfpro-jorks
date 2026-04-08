variable "packages" {
  description = "Jamf Pro packages keyed by stable internal key."
  type = map(object({
    package_name          = string
    package_file_source   = string
    category_id           = optional(string)
    info                  = optional(string)
    notes                 = optional(string)
    priority              = optional(number)
    reboot_required       = optional(bool)
    fill_user_template    = optional(bool)
    fill_existing_users   = optional(bool)
    os_requirements       = optional(string)
    swu                   = optional(bool)
    self_heal_notify      = optional(bool)
    os_install            = optional(bool)
    serial_number         = optional(string)
    suppress_updates      = optional(bool)
    ignore_conflicts      = optional(bool)
    suppress_from_dock    = optional(bool)
    suppress_eula         = optional(bool)
    suppress_registration = optional(bool)
    manifest              = optional(string)
    manifest_file_name    = optional(string)
  }))
  default = {}

  validation {
    condition = alltrue([
      for package in values(var.packages) :
      trimspace(package.package_name) != "" &&
      trimspace(package.package_file_source) != ""
    ])
    error_message = "packages entries must include a non-empty package_name and package_file_source."
  }
}
