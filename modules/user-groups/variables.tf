variable "groups" {
  description = "Jamf Pro user groups keyed by stable internal key."
  type = map(object({
    name                = string
    is_smart            = optional(bool)
    is_notify_on_change = optional(bool)
    site_id             = optional(number)
    assigned_user_ids   = optional(list(number))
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
      for group in values(var.groups) : trimspace(group.name) != ""
    ])
    error_message = "groups entries must have a non-empty name."
  }
}
