# Architecture Note

## Purpose

This document is the first-pass design for managing the `Jorks` Jamf Pro tenant with Terraform and GitHub Actions.

It is intentionally lightweight. The aim is to give us a good starting shape that:

- works well for a single Jamf Pro tenant today
- can expand to multiple Jamf Pro tenants later
- supports Git-based review and automation
- stays pragmatic about what should and should not be managed as code

## Recommendation

Use the starter repository from `neilmartin83/terraform-jamfpro-starter` as a pattern library, not as a direct template to copy in full.

Why:

- it demonstrates a strong Jamf-specific module layout
- it mixes the community `jamfpro` provider with Jamf's `jamfplatform` provider
- it assumes a more mature multi-environment promotion model than this repo needs right now
- copying everything up front would likely create too much noise, too many example resources, and too much maintenance overhead for a brand new server

For `Jorks`, start smaller and grow into the pattern.

## Provider Strategy

Use both providers, with clear boundaries:

### 1. `deploymenttheory/jamfpro`

Primary provider for most Jamf Pro configuration:

- categories
- sites if needed later
- buildings and departments if useful for sample data
- scripts
- packages metadata
- computer and mobile groups
- configuration profiles
- policies
- enrollment-related Jamf Pro objects
- app installers and App Store app assignments

This is the main provider because it currently has the broader Jamf Pro coverage.

### 2. `Jamf-Concepts/jamfplatform`

Use selectively for newer Jamf platform services, especially where the community provider does not apply.

Good candidates:

- Blueprints
- Compliance Benchmarks
- newer platform-style workflows as they become useful

Rule of thumb:

- if a resource exists in `jamfpro` and is mature there, prefer `jamfpro`
- if the capability only exists in `jamfplatform`, use `jamfplatform`
- do not force first-party usage everywhere yet just for ideological purity

## Management Philosophy

Manage the things that benefit from review, repeatability, and reuse.

Definitely manage in Terraform:

- foundational categories and naming conventions
- enrollment building blocks
- key smart/static groups
- important configuration profiles
- policies that install or configure core software
- extension attributes that support your reporting/app use cases
- representative demo data structures where they help your separate API project

Probably manage in Terraform:

- package metadata and installer definitions
- selected App Store / VPP app assignments
- LAPS, inventory, and check-in settings
- declarative or blueprint-based controls if they become part of your intended workflow

Usually leave in the GUI unless they prove painful or repetitive:

- one-off experiments
- ephemeral troubleshooting settings
- rarely changed cosmetic settings
- low-risk admin preferences with poor Terraform ergonomics
- anything with weak provider coverage or awkward import/state behavior

The bar should be: "Will future-you be glad this is versioned?"

## Suggested Repository Shape

Start with a reusable single-tenant layout:

```text
terraform-jamfpro-jorks/
├── README.md
├── docs/
│   └── architecture.md
├── providers.tf
├── versions.tf
├── variables.tf
├── locals.tf
├── main.tf
├── outputs.tf
├── modules/
│   ├── foundation/
│   ├── enrollment/
│   ├── groups/
│   ├── profiles/
│   ├── policies/
│   ├── apps/
│   ├── inventory/
│   └── platform/
└── tenants/
    └── jorks/
        ├── terraform.tfvars.example
        └── values.auto.tfvars.json
```

### Why this shape

This keeps the codebase oriented around reusable building blocks instead of one huge root module.

It also creates a clean path to future multi-tenant use:

- keep shared logic in `modules/`
- keep tenant-specific values in `tenants/<name>/`
- keep one root stack for now
- later, add separate state backends or workspaces per tenant

## Multi-Tenant Direction

Design for multiple Jamf Pro servers, but do not over-engineer for it immediately.

Recommended approach:

- one codebase
- one root configuration pattern
- separate variable sets per tenant
- separate remote state per tenant
- separate GitHub Actions workflow inputs or environments per tenant

Avoid for now:

- a forced `dev -> staging -> prod` branch model for the same tenant
- trying to model multiple Jamf tenants inside one Terraform state
- deeply nested module trees before we know the real object boundaries

For this project, "multi-environment" should mean "multiple Jamf servers/tenants" more than "software lifecycle environments".

## Suggested Initial Scope

Phase 1 should focus on getting the server usable and structurally sound.

### Phase 1: Foundation

- Terraform project scaffold
- provider configuration
- secret handling
- remote state
- basic CI checks
- foundational Jamf settings that are stable and low-risk
- categories, departments, buildings, and naming conventions as needed

### Phase 2: Enrollment Readiness

- automated device enrollment related configuration
- prestage configuration
- baseline smart groups
- baseline computer/mobile configuration profiles
- core enrollment policies

### Phase 3: Representative Demo Data

- realistic categories
- realistic groups
- a few representative apps and policies
- inventory fields and extension attributes that support your separate API work

### Phase 4: Selective Advanced Features

- blueprints
- compliance benchmarks
- more advanced workflows only if they clearly help

## GitHub Actions Strategy

Start simpler than the starter repo.

Recommended first workflow:

- `terraform fmt -check`
- `terraform init`
- `terraform validate`
- optional `terraform plan` on pull requests when secrets/state are available

Then add controlled apply:

- manual GitHub Actions workflow dispatch
- target tenant selected as an input
- protected GitHub environment for production-like tenants

This is safer for a new Jamf tenant than immediate auto-apply.

## Recommended Delivery Model

Based on the current project direction:

- Git should be the source of truth
- GitHub Actions should be the normal path for apply
- local Terraform should still be supported for fast iteration and recovery work

That means:

- local `terraform plan` is fine
- local `terraform apply` is allowed, but should be the exception rather than the default
- GitHub Actions should remain the canonical automation path

### Beta Tenant as Preflight

Using the second tenant as a beta or staging tenant is a good idea.

Recommended model:

- pull requests run `fmt`, `init`, `validate`, and `plan`
- optional manual apply of the PR branch to the beta tenant for real-world testing
- after review and beta validation, merge to `main`
- `main` then applies to `Jorks` through a protected environment

This gives you:

- no long-lived environment branches
- one mainline history
- a real Jamf tenant for confidence testing
- clear separation between "try the change" and "promote the change"

Important caveat:

- this works best if beta and `Jorks` are structurally similar
- if beta drifts too far from `Jorks`, successful beta applies will become less predictive

So the goal should be:

- same module code
- different tenant values
- similar baseline structure

## Repo Visibility and Security

This repository can be public, but only if the workflow design is deliberately conservative.

Public is reasonable if:

- no credentials, tokens, tenant URLs with sensitive paths, or exported state are committed
- apply jobs use protected GitHub environments
- apply jobs require explicit approval
- workflows do not expose secrets to untrusted pull request code
- `GITHUB_TOKEN` permissions are reduced to the minimum needed
- third-party actions are pinned and reviewed

Public is not ideal if:

- you want unattended auto-apply from broad triggers
- you expect lots of outside pull requests against active deployment workflows
- your Jamf objects themselves contain sensitive internal naming, inventory logic, or business data

For a personal learning repo, the safest pattern is usually:

- keep the infrastructure repo private at first
- or make it public but keep applies manual and environment-gated
- optionally publish a sanitized example repo later if you want the learning/clout angle without operational risk

My recommendation right now:

- private first while the workflow matures
- public later once secrets handling, environment protections, and tenant data shape are all proven

## State and Secrets

Use remote state early.

Recommended:

- GitHub Actions for automation
- remote Terraform/OpenTofu state in a proper backend
- GitHub Actions secrets or environment secrets for provider credentials

Do not commit:

- OAuth client secrets
- Jamf Platform credentials
- ADE tokens
- VPP tokens

Operational note:

- Jamf Cloud behavior is sensitive to concurrency and sticky-session issues
- prefer `-parallelism=1` for apply operations against Jamf Pro

## Jamf-Specific Design Rules

1. Prefer stable identifiers and naming conventions from day one.
2. Add resources in small batches so plans stay understandable.
3. Treat destructive changes carefully, especially around profiles, prestages, and app assignments.
4. Keep modules organized by operational domain, not by every single API object type.
5. Separate "real baseline" objects from "demo/sample" objects if both will exist.
6. Expect some settings to remain manual until provider coverage and ergonomics improve.

## Opinionated Module Direction

Prefer these module boundaries first:

- `foundation`
  - categories
  - buildings
  - departments
  - general settings that rarely change
- `enrollment`
  - prestages
  - ADE/VPP related configuration
  - baseline enrollment flows
- `groups`
  - smart groups
  - static groups
- `profiles`
  - computer and mobile configuration profiles
- `policies`
  - scripts
  - policies
  - policy scoping logic
- `apps`
  - app installers
  - App Store / VPP app resources
- `inventory`
  - extension attributes
  - inventory collection settings
- `platform`
  - blueprints
  - compliance benchmarks

This is slightly less granular than the starter repo and should be easier to navigate early on.

## What Not To Do Yet

- do not start by importing everything from the GUI
- do not try to model every Jamf setting just because it exists
- do not build a giant example-heavy root module
- do not assume the first-party provider can replace all `jamfpro` resources today
- do not enable unattended auto-apply until we trust the plans and resource behavior

## Current Decision

The current best starting point is:

- use the starter repo as inspiration
- create a smaller custom scaffold for `Jorks`
- make `deploymenttheory/jamfpro` the primary provider
- add `Jamf-Concepts/jamfplatform` only where it gives clear value
- design around future multiple Jamf tenants, not around fake internal environments
- keep GitHub Actions as the primary apply path
- support local Terraform for speed, but treat it as secondary
- use the beta tenant as a preflight environment instead of long-lived Git branches

## Questions To Answer Next

These are the next decisions that will shape the scaffold:

1. Should beta applies from pull requests be manual approval only, or automatic after checks pass?
2. Do you want `main` to auto-apply to `Jorks`, or should production-like applies also stay manual at first?
3. Which GitHub state backend do you want to use, or should we keep backend wiring abstract for the first scaffold?
4. Do you want extension attributes and inventory shaping treated as an early priority for your separate API project?

## Sources Consulted

- Jamf Pro API developer resources:
  - https://developer.jamf.com/jamf-pro/docs/jamf-pro-api-developer-resources
- Jamf introduction to managing Jamf configuration with Terraform:
  - https://trusted.jamf.com/docs/managing-jamf-configuration-with-terraform-an-introduction
- Jamf blog on Git/Terraform/CI-CD for Jamf Pro:
  - https://www.jamf.com/blog/automate-apple-endpoints-terraform-gitlab-cicd-jamf-pro/
- Deployment Theory Jamf Pro provider repository:
  - https://github.com/deploymenttheory/terraform-provider-jamfpro
- Jamf Concepts Jamf Platform provider repository:
  - https://github.com/Jamf-Concepts/terraform-provider-jamfplatform
- Neil Martin starter repository:
  - https://github.com/neilmartin83/terraform-jamfpro-starter
