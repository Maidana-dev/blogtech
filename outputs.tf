output "db_endopoint" {
  description = "Host de la base de datos para la app"
  value       = aws_db_instance.rds_db.address
}

output "db_secret_arn" {
  description = "ARN del secret con usuario y contraseña de RDS"
  value       = aws_db_instance.rds_db.master_user_secret[0].secret_arn
}