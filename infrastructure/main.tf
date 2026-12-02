module "ecr" {
  source = "./modules/ecr"
}

module "ecs" {
  source             = "./modules/ecs"
  execution_role_arn = module.ecr.aws_ecr_repository
  aws_ecr_repository = module.ecr.aws_ecr_repository
}

module "iam" {
  source = "./modules/iam"
}

module "vpc" {
  source = "./modules/vpc"
}

module "alb" {
  source      = "./modules/alb"
  project-vpc = module.vpc.vpc_id
  subnet1-id  = module.vpc.subnet1-id
  subnet2-id  = module.vpc.subnet2-id
  aws_acm_certificate = module.acm.aws_acm_certificate
}

module "acm" {
  source       = "./modules/acm"
  aws_lb       = module.alb.aws_lb
  domain_name  = var.domain_name
  alb_dns_name = module.alb.alb_dns_name
  alb_zone_id  = module.alb.alb_zone_id
}


