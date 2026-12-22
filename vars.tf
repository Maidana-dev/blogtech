variable "region" {
  description = "Region del usuario que se conectara con AWS CLI"
  type        = string
  default     = "us-east-2"
}

variable "environment" {
  description = "hace referencia al tipo de entorno en el que se esta trabajando"
  type        = string
  default     = "dev"
}

variable "cant_az" {
  description = "Cantidad maxima de az que se quieran utilizar"
  type        = number
  default     = 2
}

variable "vpc_cidr" {
  description = "red en la que se situaran las subnets"
  type        = string
  default     = "10.0.0.0/16"
}

variable "db_port" {
  description = "Este es el puerto por el que se intactuara con la base de datos"
  type        = number
  default     = 5432
}

variable "app_port" {
  description = "Este es el puerto por el que se intactuara con la aplicación"
  type        = number
  default     = 80
}

variable "multi_az_option" {
  description = "Activa o desactiva la creacion de db en multiples az"
  type        = bool
  default     = false
}

variable "backup_retention_period" {
  description = "Contiene el tiempo de vida del backup"
  type        = number
  default     = 1
}