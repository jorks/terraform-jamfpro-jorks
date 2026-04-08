# terraform-jamfpro-jorks

Terraform for the `beta` and `jorks` Jamf Pro tenants.

This repository is organized as enterprise configuration-as-code for Jamf Pro:

- `catalog/` defines the desired state with stable internal keys
- `assets/` stores uploaded content such as scripts and profiles
- `modules/` implements Jamf object creation by domain
- `tenants/` holds tenant-specific values only

The current Terraform scope now covers the main catalog-backed object domains needed to start building out Jamf content:

- provider: `deploymenttheory/jamfpro`
- implemented domains: categories, computer groups, computer scripts, computer packages, computer policies, computer app installers, computer configuration profiles, mobile-device groups, mobile-device applications, mobile-device configuration profiles, and user groups
- example workflow scaffold: software updates
- default safety model: shared examples use `managed: false` and workflow examples remain gated by `workflow.status: scaffold_only` unless explicitly enabled
- CI: validate and trusted plan only
- apply workflows: intentionally deferred

## Core Model

Use stable internal keys everywhere and keep Jamf display names as values.

Example:

```yaml
categories:
  applications:
    name: Applications
```

That lets future policies, groups, app installers, and profiles reference `applications` instead of fragile display names or IDs.

## Repository Layout

See [docs/project-structure.md](docs/project-structure.md) for the canonical tree and [docs/catalog-conventions.md](docs/catalog-conventions.md) for ownership and asset rules.

High level:

```text
.
├── catalog/
├── assets/
├── modules/
├── tenants/
├── docs/
└── .github/workflows/
```

## HCP Terraform

This repo uses HCP Terraform for remote state on the free tier.

Create these workspaces manually before planning or applying:

- `jamfpro-beta`
- `jamfpro-jorks`

Set each workspace execution mode to `Local`. This repository expects local CLI runs and GitHub Actions to execute Terraform, with HCP Terraform storing state only.

Required environment variables for local use:

- `TF_CLOUD_ORGANIZATION`
- `TF_WORKSPACE`
- `TF_TOKEN_app_terraform_io`
- `TF_VAR_jamfpro_client_id`
- `TF_VAR_jamfpro_client_secret`

If you prefer to keep your token in `TF_API_TOKEN`, export the Terraform-native variable before running commands:

```bash
export TF_TOKEN_app_terraform_io="$TF_API_TOKEN"
```

## Local Workflow

Validate the configuration without backend access:

```bash
export TF_CLOUD_ORGANIZATION=your-hcp-terraform-org
export TF_WORKSPACE=jamfpro-beta
terraform init -backend=false
terraform validate
```

Plan a tenant with remote state:

```bash
export TF_CLOUD_ORGANIZATION=your-hcp-terraform-org
export TF_WORKSPACE=jamfpro-beta
export TF_TOKEN_app_terraform_io=your-hcp-terraform-token
export TF_VAR_jamfpro_client_id=your-jamf-client-id
export TF_VAR_jamfpro_client_secret=your-jamf-client-secret

terraform init
terraform plan -parallelism=1 -var-file="tenants/beta/tenant.auto.tfvars.json"
```

Replace `beta` with `jorks` when working against the other tenant.

## GitHub Actions

The workflow in [.github/workflows/terraform-validate.yml](.github/workflows/terraform-validate.yml) does two things:

- `validate` runs `fmt`, `init -backend=false`, and `validate` without secrets
- `plan` runs a trusted matrix plan for `beta` and `jorks` when secrets are available and the event is trusted

Required GitHub configuration:

- repository or organization variable: `TF_CLOUD_ORGANIZATION`
- environment secret for `beta`: `TF_API_TOKEN`
- environment secret for `beta`: `TF_VAR_jamfpro_client_id`
- environment secret for `beta`: `TF_VAR_jamfpro_client_secret`
- environment secret for `jorks`: `TF_API_TOKEN`
- environment secret for `jorks`: `TF_VAR_jamfpro_client_id`
- environment secret for `jorks`: `TF_VAR_jamfpro_client_secret`

The workflow does not apply. That is intentionally deferred until the plans are proven and the tenant wiring is stable.

## Notes

- `catalog/global/categories.yaml` is the source of truth for categories
- shared and workflow catalogs now feed the implemented object modules through keyed locals in the root module
- example objects are included in catalog files for reference, but most are disabled by default until you opt them in
- module outputs define reusable module interfaces, while root outputs re-export selected values from the active stack for CLI use and future remote-state consumers
- use `-parallelism=1` for Jamf Pro plans and applies
- keep secrets and sensitive certificate material out of Git

For more detail, see [docs/architecture.md](docs/architecture.md), [docs/project-structure.md](docs/project-structure.md), and [docs/catalog-conventions.md](docs/catalog-conventions.md).
