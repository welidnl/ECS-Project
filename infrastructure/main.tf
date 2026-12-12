module "ecr" {
  source = "./modules/ecr"
}

module "ecs" {
  source             = "./modules/ecs"
  region             = var.region
  private-subnet-id  = module.vpc.private-subnet-id
  private-subnet2-id = module.vpc.private-subnet2-id
  target-group-arn   = module.alb.target-group-arn
  vpc_id             = module.vpc.vpc_id
  alb-sg-id          = module.alb.alb-sg-id
  execution_role_arn = module.iam.aws_execution_role
  aws_ecr_repository = module.ecr.aws_ecr_repository.repository_url
  ecr_repository_url = module.ecr.ecr_repository_url
}

module "iam" {
  source = "./modules/iam"
}

module "vpc" {
  source = "./modules/vpc"
}

module "alb" {
  source              = "./modules/alb"
  vpc_id              = module.vpc.vpc_id
  subnet1-id          = module.vpc.subnet1-id
  subnet2-id          = module.vpc.subnet2-id
  aws_acm_certificate = module.domain.aws_acm_certificate
}

module "domain" {
  source       = "./modules/domain"
  domain_name  = var.domain_name
  alb_dns_name = module.alb.alb_dns_name
  alb_zone_id  = module.alb.alb_zone_id
}


