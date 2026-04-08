locals {
  jamfpro_instance_fqdn = trimsuffix(trimspace(var.jamfpro_instance_domain), "/")

  categories_catalog = yamldecode(file("${path.module}/catalog/global/categories.yaml"))
  categories_by_key = {
    for key, category in try(local.categories_catalog.categories, {}) :
    key => {
      name     = trimspace(category.name)
      priority = try(tonumber(category.priority), null)
    }
  }
}
