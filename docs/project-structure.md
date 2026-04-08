# Project Structure

This document describes the canonical repository tree.

The tree includes `...` in places where more files and folders are expected to appear over time.

```text
terraform-jamfpro-jorks/
├── .github/
│   └── workflows/
│       ├── terraform-validate.yml
│       └── ...
├── assets/
│   ├── global/
│   │   ├── branding/
│   │   ├── certificates/
│   │   └── ...
│   ├── computer/
│   │   ├── shared/
│   │   │   ├── scripts/
│   │   │   ├── configuration-profiles/
│   │   │   ├── extension-attributes/
│   │   │   ├── packages/
│   │   │   ├── certificates/
│   │   │   └── ...
│   │   └── workflows/
│   │       ├── software-updates/
│   │       └── ...
│   ├── mobile-device/
│   │   ├── shared/
│   │   │   ├── configuration-profiles/
│   │   │   ├── extension-attributes/
│   │   │   ├── certificates/
│   │   │   └── ...
│   │   └── workflows/
│   │       └── ...
│   ├── user/
│   │   └── ...
│   └── README.md
├── catalog/
│   ├── global/
│   │   ├── categories.yaml
│   │   ├── server-settings.yaml
│   │   ├── branding.yaml
│   │   ├── integrations.yaml
│   │   ├── enrollment.yaml
│   │   ├── network.yaml
│   │   └── ...
│   ├── computer/
│   │   ├── shared/
│   │   │   ├── groups/
│   │   │   ├── extension-attributes/
│   │   │   ├── packages/
│   │   │   ├── app-installers/
│   │   │   ├── applications/
│   │   │   ├── scripts/
│   │   │   ├── policies/
│   │   │   ├── configuration-profiles/
│   │   │   ├── prestage/
│   │   │   ├── restricted-software/
│   │   │   └── ...
│   │   └── workflows/
│   │       ├── software-updates.yaml
│   │       └── ...
│   ├── mobile-device/
│   │   ├── shared/
│   │   │   ├── groups/
│   │   │   ├── extension-attributes/
│   │   │   ├── applications/
│   │   │   ├── configuration-profiles/
│   │   │   ├── prestage/
│   │   │   └── ...
│   │   └── workflows/
│   │       └── ...
│   ├── user/
│   │   ├── shared/
│   │   │   ├── groups/
│   │   │   └── ...
│   │   └── workflows/
│   │       └── ...
│   └── README.md
├── docs/
│   ├── architecture.md
│   ├── catalog-conventions.md
│   ├── project-structure.md
│   └── ...
├── modules/
│   ├── categories/
│   ├── global-settings/
│   ├── computer-groups/
│   ├── computer-scripts/
│   ├── computer-packages/
│   ├── computer-app-installers/
│   ├── computer-policies/
│   ├── computer-configuration-profiles/
│   ├── mobile-device-groups/
│   ├── mobile-device-applications/
│   ├── mobile-device-configuration-profiles/
│   ├── user-groups/
│   └── ...
├── tenants/
│   ├── beta/
│   │   └── tenant.auto.tfvars.json
│   └── jorks/
│       └── tenant.auto.tfvars.json
├── locals.tf
├── main.tf
├── outputs.tf
├── providers.tf
├── variables.tf
└── versions.tf
```

## Notes

- `catalog/` is the source of truth for desired state.
- `assets/` stores file content, not relationships.
- `modules/` stay grouped by Jamf domain, not by tenant.
- `tenants/` stay intentionally thin.
- Future growth should prefer adding files within this structure rather than introducing new top-level patterns.
