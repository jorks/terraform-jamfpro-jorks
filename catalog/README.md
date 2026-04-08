# Catalog

Catalog files describe the desired Jamf state using stable internal keys.

Use this tree for definitions and relationships, not for raw uploaded file content.

- `global/` holds shared cross-platform objects and server-wide settings.
- `computer/`, `mobile-device/`, and `user/` hold platform-specific objects.
- `workflows/` folders group related objects by outcome, not by Jamf API type.

Cross-references should always use stable keys such as `applications` or `software_update_eligible`, not Jamf display names or IDs.

