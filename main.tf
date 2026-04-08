module "categories" {
  source = "./modules/categories"

  categories = local.categories_by_key
}
