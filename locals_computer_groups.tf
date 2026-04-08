locals {
  computer_static_groups = merge(
    {
      for key, group in try(yamldecode(file("${path.module}/catalog/computer/shared/groups/static-groups.yaml")).static_groups, {}) :
      key => {
        name                  = trimspace(group.name)
        description           = try(trimspace(group.description), null)
        site_id               = try(tonumber(group.site_id), null)
        assigned_computer_ids = [for id in try(group.assigned_computer_ids, []) : tonumber(id)]
      }
      if try(group.managed, true)
    },
    merge({}, [
      for workflow_key, catalog in local.computer_workflow_catalogs : {
        for key, group in try(catalog.static_groups, {}) :
        key => {
          name                  = trimspace(group.name)
          description           = try(trimspace(group.description), null)
          site_id               = try(tonumber(group.site_id), null)
          assigned_computer_ids = [for id in try(group.assigned_computer_ids, []) : tonumber(id)]
        }
        if try(group.managed, try(catalog.workflow.status, "") != "scaffold_only")
      }
    ]...)
  )

  computer_smart_groups = merge(
    {
      for key, group in try(yamldecode(file("${path.module}/catalog/computer/shared/groups/smart-groups.yaml")).smart_groups, {}) :
      key => {
        name        = trimspace(group.name)
        description = try(trimspace(group.description), null)
        site_id     = try(tonumber(group.site_id), null)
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
    },
    merge({}, [
      for workflow_key, catalog in local.computer_workflow_catalogs : {
        for key, group in try(catalog.smart_groups, {}) :
        key => {
          name        = trimspace(group.name)
          description = try(trimspace(group.description), null)
          site_id     = try(tonumber(group.site_id), null)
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
