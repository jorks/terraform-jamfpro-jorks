# Contributing

This repository follows a deliberate, review-first workflow.

## Repository Structure

This repository is organized around four layers:

- `catalog/` for desired-state definitions using stable keys
- `assets/` for file content uploaded into Jamf
- `modules/` for Terraform implementation by domain
- `tenants/` for tenant-specific values only

Current live Terraform scope is intentionally narrow:

- categories are live and loaded from `catalog/global/categories.yaml`
- workflow catalogs are currently illustrative scaffolding until their matching modules are implemented

When adding new Jamf content:

- keep shared definitions out of tenant files
- keep cross-references keyed by stable internal keys
- promote workflow-local objects into `shared/` when reused

## Workflow

1. Plan the change before implementing it.
2. Agree on the plan.
3. Implement in small increments.
4. Review the file changes before anything is staged.
5. Stage only after explicit approval.
6. Commit only after explicit approval.

This applies to both human and AI-assisted changes.

## Commit Size

Prefer small, agile commits made regularly.

Each commit should represent one logical change. Avoid grouping unrelated features, fixes, refactors, or documentation updates into a single commit.

Good:

- one feature
- one fix
- one focused refactor
- one documentation update tied to the same change

Avoid:

- "while I was here" commits that mix several unrelated changes
- large catch-all commits at the end of a long session
- combining separate features just because they were edited in the same sitting

## Staging And Commits

- Do not assume that completed work should be staged immediately.
- Do not assume that completed work should be committed immediately.
- Keep the working tree visible for review before any Git write step.

## Commit Messages

Use Conventional Commits.

Format:

```text
type(scope): short description
```

Scope is optional:

```text
type: short description
```

Examples:

```text
feat: add initial terraform scaffold
docs: document jamf terraform architecture
ci: add pull request validation workflow
chore: add repository editor settings
```

## Branching

During early bootstrap, work on `main` may be acceptable.

Preferred steady-state workflow:

1. sync `main`
2. create a short-lived branch
3. make changes
4. review changes
5. commit with Conventional Commits
6. open a pull request

## Pull Requests

Keep pull requests small and focused when possible.

A good pull request should:

- solve one problem
- have a clear intent
- be easy to review
- avoid unrelated cleanup unless explicitly included

## Review Reminder

If a logical change is complete and review has happened, pause before moving on and consider committing it before starting the next unrelated task.

## Asset Safety

- Scripts and configuration profiles may be committed when they are not sensitive.
- Private keys, certificate bundles, CSRs, and PEM files are treated as sensitive by default in this repository.
- Prefer repository-root-relative asset paths in catalog files.
