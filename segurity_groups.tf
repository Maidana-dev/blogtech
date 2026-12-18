module "alb_sg" {
  source  = "terraform-aws-modules/security-group/aws"
  version = "6.0.0"

  name        = "alb_sg"
  description = "Example security group"
  vpc_id      = module.vpc.vpc_id

  ingress_rules = {
    https = {
      from_port   = 443
      to_port     = 443
      ip_protocol = "tcp"
      cidr_ipv4   = "0.0.0.0/0"
      description = "HTTPS from internal"
    }
  }

  egress_rules = {
    all = {
      ip_protocol = "-1"
      cidr_ipv4   = "0.0.0.0/0"
    }
  }

  tags = {
    Environment = var.environment
  }
}

module "app_sg" {
  source  = "terraform-aws-modules/security-group/aws"
  version = "6.0.0"

  name        = "app_sg"
  description = "Este es el segurity group para el alb"
  vpc_id      = module.vpc.vpc_id

  ingress_rules = {
    https = {
      from_port   = var.app_port
      to_port     = var.app_port
      ip_protocol = "tcp"
      referenced_security_group_id = module.alb_sg.security_group_id
      description = "App port from ALB"
    }
  }

  egress_rules = {
    all = {
      ip_protocol = "-1"
      cidr_ipv4   = "0.0.0.0/0"
    }
  }

  tags = {
    Environment = var.environment
  }
}

module "db_sg" {
  source  = "terraform-aws-modules/security-group/aws"
  version = "6.0.0"

  name        = "db_sg"
  description = "Example security group"
  vpc_id      = module.vpc.vpc_id

  ingress_rules = {
    https = {
      from_port   = var.db_port
      to_port     = var.db_port
      ip_protocol = "tcp"
      referenced_security_group_id = module.app_sg.security_group_id
      description = "HTTPS from internal"
    }
  }

  tags = {
    Environment = var.environment
  }
}

