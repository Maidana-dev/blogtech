resource "aws_db_instance" "rds_db" {
  allocated_storage         = 20
  apply_immediately         = true
  db_name                   = "blogtech_${var.environment}"
  engine                    = "postgres"
  engine_version            = "17"
  final_snapshot_identifier = "blogtech-${var.environment}-final"
  identifier                = "blogtech-db-${var.environment}"
  instance_class            = "db.t3.micro"
  manage_master_user_password = true
  username                  = "blogtech_admin"
  db_subnet_group_name      = module.vpc.database_subnet_group_name
  vpc_security_group_ids    = [module.db_sg.id]
}
