variable "scripts" {
  description = "Jamf Pro computer scripts keyed by stable internal key."
  type = map(object({
    name            = string
    script_contents = string
    priority        = string
    category_id     = optional(string)
    info            = optional(string)
    notes           = optional(string)
    os_requirements = optional(string)
    parameter4      = optional(string)
    parameter5      = optional(string)
    parameter6      = optional(string)
    parameter7      = optional(string)
    parameter8      = optional(string)
    parameter9      = optional(string)
    parameter10     = optional(string)
    parameter11     = optional(string)
  }))
  default = {}

  validation {
    condition = alltrue([
      for script in values(var.scripts) :
      trimspace(script.name) != "" &&
      trimspace(script.script_contents) != "" &&
      trimspace(script.priority) != ""
    ])
    error_message = "scripts entries must include a non-empty name, script_contents, and priority."
  }
}
