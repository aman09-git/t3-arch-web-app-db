# module "networking" {
#   source = "./modules/netwroking"

#   project_name = var.project_name
#   environment = var.environment

#   vpc_cidr = vpc.vpc_cidr
#   public_subnet_cidrs = var.public_subnet_cidrs
#     private_app_subnet_cidrs = var.private_app_subnet_cidrs
#     database_subnet_cidrs = var.database_subnet_cidrs
#     availability_zones = var.availability_zones

# }

module "networking" {
  source = "./modules/networking"

  project_name = var.project_name
  environment  = var.environment

  vpc_cidr_block               = var.vpc_cidr_block
  public_subnet_cidrs          = var.public_subnet_cidrs
  web_tier_public_subnet_cidrs = var.web_tier_public_subnet_cidrs
  private_app_subnet_cidrs     = var.private_app_subnet_cidrs

  database_subnet_cidrs = var.database_subnet_cidrs
  availability_zones    = var.availability_zones
}


module "security_groups" {
  source = "./modules/security-groups"

  project_name   = var.project_name
  environment    = var.environment
  vpc_cidr_block = var.vpc_cidr_block
  vpc_id         = module.networking.vpc_id
}


module "alb" {
  source = "./modules/alb"

  project_name = var.project_name
  environment  = var.environment

  vpc_id            = module.networking.vpc_id
  public_subnet_ids = module.networking.public_subnet_ids
  alb_sg_id         = module.security_groups.alb_sg_id
}


module "web_tier" {
  source = "./modules/web_tier"

  project_name = var.project_name
  environment  = var.environment
  key_name     = var.key_name

  ami_id                     = var.ami_id
  instance_type              = var.instance_type
  web_tier_public_subnet_ids = module.networking.web_tier_public_subnet_ids
  internal_alb_dns_name      = module.internal_alb.internal_alb_dns_name
  private_app_subnet_ids     = module.networking.backend_subnet_ids


  web_sg_id             = module.security_groups.web_sg_id
  app_sg_id             = module.security_groups.app_sg_id
  target_group_arn      = module.alb.target_group_arn
  instance_profile_name = module.iam.instance_profile_name
}

module "rds" {
  source = "./modules/rds"

  project_name = var.project_name
  environment  = var.environment

  database_subnet_ids = module.networking.private_db_subnet_id
  db_sg_id            = module.security_groups.db_sg_id
  db_name             = var.db_name
  db_username         = var.db_username
  db_password         = var.db_password
}

module "route53" {

  source = "./modules/route53"

  project_name = var.project_name
  environment  = var.environment

  domain_name = var.domain_name
  subdomain   = var.environment

  alb_dns_name = module.alb.alb_dns_name
  alb_zone_id  = module.alb.alb_zone_id
}


module "iam" {

  source = "./modules/iam"

  project_name = var.project_name
  environment  = var.environment
}


module "secrets" {

  source = "./modules/secrets"

  project_name = var.project_name
  environment  = var.environment

  db_username = var.db_username
  db_password = var.db_password
}

module "monitoring" {

  source = "./modules/monitoring"

  project_name = var.project_name
  environment  = var.environment

  alb_arn_suffix         = module.alb.alb_arn_suffix
  autoscaling_group_name = module.web_tier.autoscaling_group_name
  rds_identifier         = module.rds.rds_identifier


  notification_email = var.notification_email
}

module "waf" {

  source = "./modules/waf"

  project_name = var.project_name
  environment  = var.environment

  alb_arn = module.alb.alb_arn
}

module "internal_alb" {
  source = "./modules/internal_alb"

  project_name = var.project_name
  environment  = var.environment
  vpc_id       = module.networking.vpc_id

  backend_subnet_ids = module.networking.backend_subnet_ids

  internal_alb_sg_id = module.security_groups.internal_alb_sg_id
}


module "app_tier" {

  source = "./modules/app_tier"

  project_name = var.project_name
  environment  = var.environment

  ami_id        = var.ami_id
  instance_type = var.instance_type

  backend_subnet_ids = module.networking.backend_subnet_ids

  app_sg_id = module.security_groups.app_sg_id

  target_group_arn = module.internal_alb.app_target_group_arn

  instance_profile_name = module.iam.instance_profile_name

  key_name     = var.key_name
  rds_endpoint = module.rds.rds_address

  db_name     = var.db_name
  db_username = var.db_username
  db_password = var.db_password

  min_size         = 2
  max_size         = 4
  desired_capacity = 2
}
