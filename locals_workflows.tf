locals {
  computer_workflow_catalog_files = sort(fileset(path.module, "catalog/computer/workflows/*.yaml"))
  computer_workflow_catalogs = {
    for relative_path in local.computer_workflow_catalog_files :
    trimsuffix(basename(relative_path), ".yaml") => yamldecode(file("${path.module}/${relative_path}"))
  }

  mobile_device_workflow_catalog_files = sort(fileset(path.module, "catalog/mobile-device/workflows/*.yaml"))
  mobile_device_workflow_catalogs = {
    for relative_path in local.mobile_device_workflow_catalog_files :
    trimsuffix(basename(relative_path), ".yaml") => yamldecode(file("${path.module}/${relative_path}"))
  }

  user_workflow_catalog_files = sort(fileset(path.module, "catalog/user/workflows/*.yaml"))
  user_workflow_catalogs = {
    for relative_path in local.user_workflow_catalog_files :
    trimsuffix(basename(relative_path), ".yaml") => yamldecode(file("${path.module}/${relative_path}"))
  }
}
