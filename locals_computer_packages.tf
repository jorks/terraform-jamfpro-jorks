locals {
  computer_packages = merge(
    merge({}, [
      for relative_path in sort(fileset(path.module, "catalog/computer/shared/packages/*.yaml")) : {
        for key, package in try(yamldecode(file("${path.module}/${relative_path}")).packages, {}) :
        key => {
          package_name          = trimspace(try(package.package_name, package.name))
          package_file_source   = try(trimspace(package.file), null) != null ? abspath("${path.module}/${trimspace(package.file)}") : trimspace(try(package.source, package.package_file_source))
          category_id           = try(package.category_key, null) == null ? null : tostring(module.categories.ids_by_key[trimspace(package.category_key)])
          info                  = try(trimspace(package.info), null)
          notes                 = try(trimspace(package.notes), null)
          priority              = try(tonumber(package.priority), null)
          reboot_required       = try(package.reboot_required, null)
          fill_user_template    = try(package.fill_user_template, null)
          fill_existing_users   = try(package.fill_existing_users, null)
          os_requirements       = try(trimspace(package.os_requirements), null)
          swu                   = try(package.swu, null)
          self_heal_notify      = try(package.self_heal_notify, null)
          os_install            = try(package.os_install, null)
          serial_number         = try(trimspace(package.serial_number), null)
          suppress_updates      = try(package.suppress_updates, null)
          ignore_conflicts      = try(package.ignore_conflicts, null)
          suppress_from_dock    = try(package.suppress_from_dock, null)
          suppress_eula         = try(package.suppress_eula, null)
          suppress_registration = try(package.suppress_registration, null)
          manifest              = try(trimspace(package.manifest), null)
          manifest_file_name    = try(trimspace(package.manifest_file_name), null)
        }
        if try(package.managed, true)
      }
    ]...),
    merge({}, [
      for workflow_key, catalog in local.computer_workflow_catalogs : {
        for key, package in try(catalog.packages, {}) :
        key => {
          package_name          = trimspace(try(package.package_name, package.name))
          package_file_source   = try(trimspace(package.file), null) != null ? abspath("${path.module}/${trimspace(package.file)}") : trimspace(try(package.source, package.package_file_source))
          category_id           = try(package.category_key, null) == null ? null : tostring(module.categories.ids_by_key[trimspace(package.category_key)])
          info                  = try(trimspace(package.info), null)
          notes                 = try(trimspace(package.notes), null)
          priority              = try(tonumber(package.priority), null)
          reboot_required       = try(package.reboot_required, null)
          fill_user_template    = try(package.fill_user_template, null)
          fill_existing_users   = try(package.fill_existing_users, null)
          os_requirements       = try(trimspace(package.os_requirements), null)
          swu                   = try(package.swu, null)
          self_heal_notify      = try(package.self_heal_notify, null)
          os_install            = try(package.os_install, null)
          serial_number         = try(trimspace(package.serial_number), null)
          suppress_updates      = try(package.suppress_updates, null)
          ignore_conflicts      = try(package.ignore_conflicts, null)
          suppress_from_dock    = try(package.suppress_from_dock, null)
          suppress_eula         = try(package.suppress_eula, null)
          suppress_registration = try(package.suppress_registration, null)
          manifest              = try(trimspace(package.manifest), null)
          manifest_file_name    = try(trimspace(package.manifest_file_name), null)
        }
        if try(package.managed, try(catalog.workflow.status, "") != "scaffold_only")
      }
    ]...)
  )
}
