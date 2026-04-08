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

module "computer_scripts" {
  source = "./modules/computer-scripts"

  scripts = local.computer_scripts
}

module "computer_packages" {
  source = "./modules/computer-packages"

  packages = local.computer_packages
}

module "computer_policies" {
  source = "./modules/computer-policies"

  policies = local.computer_policies
}
