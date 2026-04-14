variable "tenant_slug" {
  description = "Short tenant identifier used for outputs and workflow selection."
  type        = string

  validation {
    condition     = trimspace(var.tenant_slug) != ""
    error_message = "tenant_slug must not be empty."
  }
}

variable "jamfpro_instance_domain" {
  description = "Jamf Pro tenant URL, including the https:// scheme."
  type        = string

  validation {
    condition     = can(regex("^https://", var.jamfpro_instance_domain))
    error_message = "jamfpro_instance_domain must start with https://."
  }
}

variable "jamfpro_client_id" {
  description = "Jamf Pro OAuth client ID."
  type        = string
  sensitive   = true

  validation {
    condition     = trimspace(var.jamfpro_client_id) != ""
    error_message = "jamfpro_client_id must not be empty."
  }
}

variable "jamfpro_client_secret" {
  description = "Jamf Pro OAuth client secret."
  type        = string
  sensitive   = true

  validation {
    condition     = trimspace(var.jamfpro_client_secret) != ""
    error_message = "jamfpro_client_secret must not be empty."
  }
}

variable "jamfpro_load_balancer_lock" {
  description = "Whether the Jamf provider should pin requests to a single backend node."
  type        = bool
  default     = true
}

variable "external_device_enrollment_names_by_key" {
  description = "Existing Jamf Pro device enrollment instances keyed by stable internal key."
  type        = map(string)
  default     = {}

  validation {
    condition = alltrue([
      for name in values(var.external_device_enrollment_names_by_key) : trimspace(name) != ""
    ])
    error_message = "external_device_enrollment_names_by_key values must be non-empty."
  }
}
