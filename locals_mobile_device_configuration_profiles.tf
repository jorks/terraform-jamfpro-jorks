locals {
  mobile_device_configuration_profile_catalogs = merge(
    merge({}, [
      for relative_path in sort(fileset(path.module, "catalog/mobile-device/shared/configuration-profiles/*.yaml")) : {
        for key, profile in try(yamldecode(file("${path.module}/${relative_path}")).configuration_profiles, {}) :
        key => profile
      }
    ]...),
    merge({}, [
      for workflow_key, catalog in local.mobile_device_workflow_catalogs : {
        for key, profile in try(catalog.configuration_profiles, {}) :
        key => merge(profile, {
          managed = try(profile.managed, try(catalog.workflow.status, "") != "scaffold_only")
        })
      }
    ]...)
  )

  mobile_device_configuration_profiles = merge({}, [
    for key, profile in local.mobile_device_configuration_profile_catalogs : try(profile.managed, true) ? {
      (key) = {
        name                              = trimspace(profile.name)
        payloads                          = try(trimspace(profile.content), null) != null ? trimspace(profile.content) : file("${path.module}/${trimspace(profile.file)}")
        category_id                       = try(profile.category_key, null) == null ? null : tonumber(module.categories.ids_by_key[trimspace(profile.category_key)])
        deployment_method                 = try(trimspace(profile.deployment_method), null)
        description                       = try(trimspace(profile.description), null)
        level                             = try(trimspace(profile.level), null)
        payload_validate                  = try(profile.payload_validate, null)
        redeploy_days_before_cert_expires = try(tonumber(profile.redeploy_days_before_cert_expires), null)
        redeploy_on_update                = try(trimspace(profile.redeploy_on_update), null)
        site_id                           = try(tonumber(profile.site_id), null)
        scope = {
          all_jss_users           = try(profile.scope.all_jss_users, null)
          all_mobile_devices      = try(profile.scope.all_mobile_devices, null)
          building_ids            = toset([for id in try(profile.scope.building_ids, []) : tonumber(id)])
          department_ids          = toset([for id in try(profile.scope.department_ids, []) : tonumber(id)])
          jss_user_group_ids      = toset([for group_key in try(profile.scope.user_group_keys, []) : tonumber(module.user_groups.ids_by_key[trimspace(group_key)])])
          jss_user_ids            = toset([for id in try(profile.scope.jss_user_ids, []) : tonumber(id)])
          mobile_device_group_ids = toset(concat([for group_key in try(profile.scope.mobile_device_group_keys, []) : tonumber(module.mobile_device_groups.ids_by_key[trimspace(group_key)])], [for group_key in try(profile.scope.smart_group_keys, []) : tonumber(module.mobile_device_groups.ids_by_key[trimspace(group_key)])], [for group_key in try(profile.scope.static_group_keys, []) : tonumber(module.mobile_device_groups.ids_by_key[trimspace(group_key)])]))
          mobile_device_ids       = toset([for id in try(profile.scope.mobile_device_ids, []) : tonumber(id)])
          exclusions = try(profile.scope.exclusions, null) == null ? null : {
            building_ids                         = toset([for id in try(profile.scope.exclusions.building_ids, []) : tonumber(id)])
            department_ids                       = toset([for id in try(profile.scope.exclusions.department_ids, []) : tonumber(id)])
            directory_service_or_local_usernames = toset([for value in try(profile.scope.exclusions.directory_service_or_local_usernames, []) : trimspace(value)])
            directory_service_usergroup_names    = toset([for value in try(profile.scope.exclusions.directory_service_usergroup_names, []) : trimspace(value)])
            ibeacon_ids                          = toset([for id in try(profile.scope.exclusions.ibeacon_ids, []) : tonumber(id)])
            jss_user_group_ids                   = toset([for group_key in try(profile.scope.exclusions.user_group_keys, []) : tonumber(module.user_groups.ids_by_key[trimspace(group_key)])])
            jss_user_ids                         = toset([for id in try(profile.scope.exclusions.jss_user_ids, []) : tonumber(id)])
            mobile_device_group_ids              = toset(concat([for group_key in try(profile.scope.exclusions.mobile_device_group_keys, []) : tonumber(module.mobile_device_groups.ids_by_key[trimspace(group_key)])], [for group_key in try(profile.scope.exclusions.smart_group_keys, []) : tonumber(module.mobile_device_groups.ids_by_key[trimspace(group_key)])], [for group_key in try(profile.scope.exclusions.static_group_keys, []) : tonumber(module.mobile_device_groups.ids_by_key[trimspace(group_key)])]))
            mobile_device_ids                    = toset([for id in try(profile.scope.exclusions.mobile_device_ids, []) : tonumber(id)])
            network_segment_ids                  = toset([for id in try(profile.scope.exclusions.network_segment_ids, []) : tonumber(id)])
          }
          limitations = try(profile.scope.limitations, null) == null ? null : {
            directory_service_or_local_usernames = toset([for value in try(profile.scope.limitations.directory_service_or_local_usernames, []) : trimspace(value)])
            directory_service_usergroup_names    = toset([for value in try(profile.scope.limitations.directory_service_usergroup_names, []) : trimspace(value)])
            ibeacon_ids                          = toset([for id in try(profile.scope.limitations.ibeacon_ids, []) : tonumber(id)])
            network_segment_ids                  = toset([for id in try(profile.scope.limitations.network_segment_ids, []) : tonumber(id)])
          }
        }
      }
    } : {}
  ]...)
}
