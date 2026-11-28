variable "aws_region" {
  description = "Região da AWS onde os recursos serão criados"
  type        = string
}

variable "vpc_cidr" {
  description = "Bloco CIDR da VPC"
  type        = string
}

variable "public_subnet_1_cidr" {
  description = "Bloco CIDR da primeira subnet pública"
  type        = string
}

variable "public_subnet_2_cidr" {
  description = "Bloco CIDR da segunda subnet pública"
  type        = string
}

variable "instance_type" {
  description = "Tipo de instância EC2"
  type        = string
}