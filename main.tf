module "resource_group" {
  source   = "./modules/resource-group"
  name     = "${var.name_prefix}-${var.environment}-rg"
  location = var.location
  tags     = var.tags
}
