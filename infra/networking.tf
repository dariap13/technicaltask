module "network" {
  source = "./modules/network"

  aws_region               = var.aws_region
  name_prefix              = local.name_prefix
  vpc_cidr                 = var.vpc_cidr
  azs                      = local.azs
  public_subnet_cidrs      = slice(var.public_subnet_cidrs, 0, var.availability_zone_count)
  private_app_subnet_cidrs = slice(var.private_app_subnet_cidrs, 0, var.availability_zone_count)
  private_db_subnet_cidrs  = slice(var.private_db_subnet_cidrs, 0, var.availability_zone_count)
  single_nat_gateway       = var.single_nat_gateway
  tags                     = local.common_tags
}
