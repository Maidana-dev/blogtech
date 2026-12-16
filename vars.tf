variable "region" {
  description = "Region del usuario que se conectara con AWS CLI"
  type = string 
  default = "us-east-2"
}

variable "environment" {
  description = "hace referencia al tipo de entorno en el que se esta trabajando"
  type = string
  default = "dev"
}