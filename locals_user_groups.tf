locals {
  user_groups = merge(
    merge({}, [
      for relative_path in sort(fileset(path.module, "catalog/user/shared/groups/*.yaml")) : {
        for key, group in try(yamldecode(file("${path.module}/${relative_path}")).groups, {}) :
        key => {
          name                = trimspace(group.name)
          is_smart            = try(group.is_smart, false)
          is_notify_on_change = try(group.is_notify_on_change, false)
          site_id             = try(tonumber(group.site_id), null)
          assigned_user_ids   = [for id in try(group.assigned_user_ids, []) : tonumber(id)]
          criteria = [
            for index, criterion in try(group.criteria, []) : {
              name          = trimspace(criterion.name)
              search_type   = trimspace(criterion.search_type)
              value         = trimspace(criterion.value)
              and_or        = try(trimspace(criterion.and_or), null)
              opening_paren = try(criterion.opening_paren, null)
              closing_paren = try(criterion.closing_paren, null)
              priority      = try(tonumber(criterion.priority), index)
            }
          ]
        }
        if try(group.managed, true)
      }
    ]...),
    merge({}, [
      for workflow_key, catalog in local.user_workflow_catalogs : {
        for key, group in try(catalog.groups, {}) :
        key => {
          name                = trimspace(group.name)
          is_smart            = try(group.is_smart, false)
          is_notify_on_change = try(group.is_notify_on_change, false)
          site_id             = try(tonumber(group.site_id), null)
          assigned_user_ids   = [for id in try(group.assigned_user_ids, []) : tonumber(id)]
          criteria = [
            for index, criterion in try(group.criteria, []) : {
              name          = trimspace(criterion.name)
              search_type   = trimspace(criterion.search_type)
              value         = trimspace(criterion.value)
              and_or        = try(trimspace(criterion.and_or), null)
              opening_paren = try(criterion.opening_paren, null)
              closing_paren = try(criterion.closing_paren, null)
              priority      = try(tonumber(criterion.priority), index)
            }
          ]
        }
        if try(group.managed, try(catalog.workflow.status, "") != "scaffold_only")
      }
    ]...)
  )
}
