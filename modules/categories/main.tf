resource "jamfpro_category" "this" {
  for_each = var.categories

  name     = each.value.name
  priority = try(each.value.priority, null)
}
