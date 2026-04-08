# Architecture Note

## Purpose

This repository manages Jamf Pro as configuration-as-code for multiple tenants, starting with `beta` and `jorks`.

The architecture is designed for a Jamf domain that grows large over time, includes heavy cross-referencing, and mixes shared baseline objects with platform-specific workflows.

## Core Shape

The repository is split into four layers:

- `catalog/`
  - human-maintained desired state using stable keys
- `assets/`
  - uploaded file content such as scripts, profiles, extension attribute payloads, and package-related assets
- `modules/`
  - Terraform implementation grouped by Jamf object domain
- `tenants/`
  - tenant-specific values only, with separate state per tenant

This keeps the shared Jamf baseline out of tenant files and prevents every tenant from redefining the same categories, groups, policies, and other baseline objects.

## Catalog Model

Catalog files are YAML and use stable internal keys instead of Jamf display names.

Example:

```yaml
categories:
  applications:
    name: Applications
    priority: 10
```

The key `applications` is the durable internal reference. The value `Applications` is the Jamf display name.

The top-level catalog shape is:

- `catalog/global/`
  - cross-platform or server-wide definitions
- `catalog/computer/`
  - computer-specific shared objects and workflows
- `catalog/mobile-device/`
  - mobile-device-specific shared objects and workflows
- `catalog/user/`
  - user-scoped shared objects and workflows

Workflows live under the relevant platform folder rather than in a top-level `catalog/workflows/`.

## Assets Model

Assets hold file content that Jamf will ingest.

Rules:

- shared reusable content goes under `assets/<platform>/shared/`
- workflow-local content goes under `assets/<platform>/workflows/<workflow-name>/`
- catalog files reference asset paths relative to the repository root
- scripts and profiles may be committed
- private keys and sensitive certificate material must not be committed

## Shared vs Workflow-Local

Ownership rule:

- if an object is used by one workflow, it can remain workflow-local
- if an object is reused by two or more workflows, promote it into `shared/`
- if an object applies across platforms or is truly server-wide, place it in `global/`

This gives the repo a clear promotion path as it grows without forcing everything into `global/` too early.

## Terraform Scope for This Iteration

The main catalog-backed object modules are now implemented for the first delivery wave.

That means:

- `catalog/global/categories.yaml` remains the source of truth for categories
- shared and workflow catalogs now feed modules for categories, computer groups, computer scripts, computer packages, computer policies, computer app installers, computer configuration profiles, mobile-device groups, mobile-device applications, mobile-device configuration profiles, and user groups
- stable keys are resolved to Jamf IDs at the root module boundary so cross-references stay catalog-friendly
- module outputs stay keyed by stable internal key, and root outputs re-export selected IDs for future consumers
- example objects are included in the catalog for each implemented domain, but most are disabled by default with `managed: false`

Global settings remain intentionally deferred as a separate pass because they are singleton-heavy and more sensitive than the core catalog-driven domains.

## Provider and Tenant Strategy

Current provider strategy:

- primary provider: `deploymenttheory/jamfpro`
- first-party or adjacent platform modules may be adopted later where they add clear value

Current tenant strategy:

- one shared root configuration
- separate tenant files under `tenants/`
- separate HCP Terraform workspaces per tenant
- local CLI and GitHub Actions execute Terraform
- HCP Terraform stores state in local execution mode

## Delivery Model

Git remains the source of truth.

Current workflow:

- local `plan` is fine
- local `apply` is possible but should be the exception
- GitHub Actions performs validation and trusted plans
- apply workflows are intentionally deferred

Beta is expected to become the preflight tenant later, with `jorks` following as the protected production-like tenant.
