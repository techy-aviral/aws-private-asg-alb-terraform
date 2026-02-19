module "vpc" {
  source = "./modules/vpc"
}

module "security_group" {
  source = "./modules/security_groups"
  vpc_id = module.vpc.vpc_id
}

module "autoscaling_group" {
  source = "./modules/auto_scale_group"
  subnet_id = module.vpc.my_private_subnet
  vpc_security_group_ids = [module.security_group.security_group_id]
  aws_lb_target_group = module.load_balancer.target_group
}

module "load_balancer" {
  source = "./modules/load_balancer"
  vpc_id = module.vpc.vpc_id
  lb_security_group = [module.security_group.lb_security_group_id]
  lb_subnets = [module.vpc.my_public_subnet,module.vpc.my_public_subnet2]
}