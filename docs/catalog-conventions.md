# Catalog Conventions

## Stable Keys

Use stable internal keys for every cross-reference.

Good:

```yaml
categories:
  applications:
    name: Applications
```

Avoid using Jamf display names as internal references.

## Shared vs Workflow-Local

Use these ownership rules:

- `global/` for cross-platform or server-wide definitions
- `shared/` for platform-specific objects reused by multiple workflows
- `workflows/<name>` for objects and assets that belong to one workflow only

If an object becomes shared by two or more workflows, promote it out of the workflow and into `shared/` or `global/`.

## Asset References

Catalog files should reference assets using repository-root-relative paths.

Example:

```yaml
scripts:
  run_software_updates:
    file: assets/computer/workflows/software-updates/scripts/run-software-updates.sh
```

Keep the catalog focused on intent and relationships. Keep the raw file content in `assets/`.

## Sensitive Material

These are normally safe to commit:

- shell scripts
- configuration profiles
- extension attribute payloads
- non-sensitive sample assets

These should not be committed:

- private keys
- PKCS#12 bundles
- CSRs
- PEM files, which are treated as sensitive by default in this repository

The `.gitignore` is intentionally expanded to reduce the chance of accidentally committing sensitive certificate material.
