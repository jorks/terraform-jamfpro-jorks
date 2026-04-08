# Assets

Assets store file content that Jamf will ingest, such as scripts, configuration profiles, extension attribute payloads, packages, and certificates.

- Keep shared reusable files under `shared/`.
- Keep workflow-local files under `workflows/<workflow-name>/`.
- Do not commit private keys or other sensitive certificate material.

Catalog files should reference asset paths relative to the repository root.

