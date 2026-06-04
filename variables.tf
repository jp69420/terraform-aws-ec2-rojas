variable "ami" {
  description = "ID de la AMI para la instancia EC2"
  type        = string
  default     = "ami-0e86e20dae9224db8"
}

variable "instance_type" {
  description = "Tipo de instancia EC2"
  type        = string
  default     = "t2.micro"
}

variable "subnet_id" {
  description = "ID de la subnet donde se desplegará la instancia"
  type        = string
}

variable "security_group_ids" {
  description = "Lista de IDs de security groups asociados a la instancia"
  type        = list(string)
}

variable "name_prefix" {
  description = "Prefijo para nombrar los recursos"
  type        = string
  default     = "AUY1105-rojas"
}