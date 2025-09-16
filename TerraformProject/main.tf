module "iam" {
  source        = "./modules/iam"
}

module "monitoring" {
  source        = "./modules/monitoring"
  config_role_arn  = module.iam.config_role_arn
}

module "network" {
  source        = "./modules/network"
}

module "security_groups" {
  source        = "./modules/security_groups"
  vpc_id = module.network.vpc_id
}


provider "aws" {
  region = "eu-north-1" 
  shared_credentials_files = ["/home/kalbhairav/.aws/credentials"]
}