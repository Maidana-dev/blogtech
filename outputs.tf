output "db_endopoint" {
  description = "Host de la base de datos para la app"
  value       = module.db.db_instance_address
}

output "db_secret_arn" {
  description = "ARN del secret con usuario y contraseña de RDS"
  value       = module.db.db_instance_master_user_secret_arn
}