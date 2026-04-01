# terraform-jamfpro-jorks

Terraform for the `Jorks` Jamf Pro server.

This repository is intended to manage Jamf Pro as configuration-as-code using:

- `deploymenttheory/jamfpro` for the broad Jamf Pro object model
- `Jamf-Concepts/jamfplatform` only where Jamf's newer platform APIs add value

The initial goal is pragmatic, not total coverage:

- get the instance into a working state for device enrollment
- build representative data and configuration for homelab and demo use
- avoid codifying low-value settings that are easier to manage in the GUI
- keep the structure reusable so the same design can target future Jamf Pro servers

Start with the architecture note:

- [`docs/architecture.md`](docs/architecture.md)

