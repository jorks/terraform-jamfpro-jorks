module "categories" {
  source = "./modules/categories"

  categories = local.categories_by_key
}

module "computer_groups" {
  source = "./modules/computer-groups"

  smart_groups  = local.computer_smart_groups
  static_groups = local.computer_static_groups
}

module "mobile_device_groups" {
  source = "./modules/mobile-device-groups"

  smart_groups  = local.mobile_device_smart_groups
  static_groups = local.mobile_device_static_groups
}

module "user_groups" {
  source = "./modules/user-groups"

  groups = local.user_groups
}
