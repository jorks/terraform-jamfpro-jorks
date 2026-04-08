variable "static_groups" {
  description = "Jamf Pro static mobile device groups keyed by stable internal key."
  type = map(object({
    name                       = string
    site_id                    = optional(number)
    assigned_mobile_device_ids = optional(list(number))
  }))
  default = {}

  validation {
    condition = alltrue([
      for group in values(var.static_groups) : trimspace(group.name) != ""
    ])
    error_message = "static_groups entries must have a non-empty name."
  }
}

variable "smart_groups" {
  description = "Jamf Pro smart mobile device groups keyed by stable internal key."
  type = map(object({
    name        = string
    description = optional(string)
    site_id     = optional(number)
    criteria = optional(list(object({
      name          = string
      search_type   = string
      value         = string
      and_or        = optional(string)
      opening_paren = optional(bool)
      closing_paren = optional(bool)
      priority      = optional(number)
    })))
  }))
  default = {}

  validation {
    condition = alltrue([
      for group in values(var.smart_groups) : trimspace(group.name) != ""
    ])
    error_message = "smart_groups entries must have a non-empty name."
  }
}
