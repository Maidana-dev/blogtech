
module "db" {
  source     = "terraform-aws-modules/rds/aws"
  version    = "7.2.2"

  identifier = "blogtech-db-${var.environment}"

  engine                = "postgres"
  engine_version        = "17"
  instance_class        = "db.t3.micro"
  allocated_storage     = 20
  max_allocated_storage = 100

  db_name               = "blogtech_${var.environment}"
  username              = "blogtech_admin"
  port                  = var.db_port

  manage_master_user_password_rotation              = true
  master_user_password_rotate_immediately           = false
  master_user_password_rotation_schedule_expression = "rate(15 days)"

  multi_az                        = var.multi_az_option

  db_subnet_group_name            = module.vpc.database_subnet_group_name
  vpc_security_group_ids          = [module.db_sg.id]

  maintenance_window              = "Mon:03:00-Mon:06:00"
  backup_window                   = "06:00-09:00"
  enabled_cloudwatch_logs_exports = ["postgresql", "upgrade"]
  create_cloudwatch_log_group     = true
  backup_retention_period         = var.backup_retention_period

  create_db_option_group          = false
  # Enhanced Monitoring - see example for details on how to create the role
  # by yourself, in case you don't want to create it automatically
  monitoring_interval             = "60"
  monitoring_role_name            = "blogtech-rds-monitoring-${var.environment}"
  create_monitoring_role          = true
  monitoring_role_description     = "Description for monitoring role"

  tags = {
    Owner       = "Pablo"
    Environment = var.environment
  }



  # DB parameter group
  family = "postgres17"

  # Database Deletion Protection
  deletion_protection = false
  skip_final_snapshot = true

}
