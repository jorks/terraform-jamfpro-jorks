resource "jamfpro_static_mobile_device_group" "this" {
  for_each = var.static_groups

  name                       = each.value.name
  site_id                    = try(each.value.site_id, null)
  assigned_mobile_device_ids = try(each.value.assigned_mobile_device_ids, null)
}

resource "jamfpro_smart_mobile_device_group_v1" "this" {
  for_each = var.smart_groups

  name        = each.value.name
  description = try(each.value.description, null)
  site_id     = try(each.value.site_id, null) == null ? null : tostring(each.value.site_id)

  dynamic "criteria" {
    for_each = [
      for index, criterion in try(each.value.criteria, []) : merge(criterion, {
        and_or        = try(criterion.and_or, "and")
        closing_paren = try(criterion.closing_paren, false)
        opening_paren = try(criterion.opening_paren, false)
        priority      = try(criterion.priority, index)
      })
    ]

    content {
      name          = criteria.value.name
      search_type   = criteria.value.search_type
      value         = criteria.value.value
      and_or        = criteria.value.and_or
      closing_paren = criteria.value.closing_paren
      opening_paren = criteria.value.opening_paren
      priority      = criteria.value.priority
    }
  }
}
