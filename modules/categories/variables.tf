variable "categories" {
  description = "Jamf Pro categories keyed by stable internal key."
  type = map(object({
    name     = string
    priority = optional(number)
  }))

  validation {
    condition = (
      length(var.categories) > 0 &&
      alltrue([
        for category in values(var.categories) : trimspace(category.name) != ""
      ])
    )
    error_message = "categories must contain at least one non-empty category name."
  }
}
