terraform {
  required_version = ">= 1.8.0"

  cloud {}

  required_providers {
    jamfpro = {
      source  = "deploymenttheory/jamfpro"
      version = "~> 0.36.0"
    }
  }
}
