resource "jamfpro_script" "this" {
  for_each = var.scripts

  name            = each.value.name
  script_contents = each.value.script_contents
  priority        = each.value.priority
  category_id     = try(each.value.category_id, null)
  info            = try(each.value.info, null)
  notes           = try(each.value.notes, null)
  os_requirements = try(each.value.os_requirements, null)
  parameter4      = try(each.value.parameter4, null)
  parameter5      = try(each.value.parameter5, null)
  parameter6      = try(each.value.parameter6, null)
  parameter7      = try(each.value.parameter7, null)
  parameter8      = try(each.value.parameter8, null)
  parameter9      = try(each.value.parameter9, null)
  parameter10     = try(each.value.parameter10, null)
  parameter11     = try(each.value.parameter11, null)
}
