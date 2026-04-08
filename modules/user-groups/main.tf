resource "jamfpro_user_group" "this" {
  for_each = var.groups

  name                = each.value.name
  is_smart            = try(each.value.is_smart, false)
  is_notify_on_change = try(each.value.is_notify_on_change, false)
  site_id             = try(each.value.site_id, null)
  assigned_user_ids   = try(each.value.assigned_user_ids, null)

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
