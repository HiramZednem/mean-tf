###############################################################
# Archivo.......: variables.tf
# Proyecto......: Terraform MEAN Stack
# Autor.........: Carlos Hiram Culebro Mendez, Hugo Eloy Vargas Escorcia, Martin Ramirez Aboytes, Elizabeth Angulo Pizan
# Curso.........: Maestría en DevOps - Herramientas DevOps - Ejercicio Grupal
# Última actualización:
#   Julio 2026
###############################################################

###############################################################
# Región AWS
###############################################################
variable "aws_region" {
  description = "Región donde se desplegará la infraestructura."
  type        = string
}

###############################################################
# Nombre del proyecto
###############################################################
variable "project_name" {
  description = "Nombre del proyecto utilizado para etiquetar los recursos."
  type        = string
}

###############################################################
# Ambiente
###############################################################
variable "environment" {
  description = "Entorno de despliegue las propuestas son (Dev, QA, Preprod, Prod)."
  type        = string
}

###############################################################
# Llave SSH
###############################################################
variable "key_name" {
  description = "Nombre del Key Pair existente en AWS."
  type        = string
}

###############################################################
# Dirección IP pública del administrador
###############################################################
variable "my_ip" {
  description = "Dirección IP pública autorizada para acceder por SSH."
  type        = string
}

###############################################################
# VPC existente
###############################################################
variable "vpc_id" {
  description = "Identificador de la VPC donde se desplegarán las instancias."
  type        = string
}

###############################################################
# Subred existente
###############################################################
variable "subnet_id" {
  description = "Identificador de la Subnet donde se desplegarán las instancias."
  type        = string
}

###############################################################
# Nombre de la instancia MongoDB
###############################################################
variable "mongodb_instance_name" {
  description = "Nombre de la instancia EC2 para MongoDB."
  type        = string
}

###############################################################
# Tipo de instancia MongoDB
###############################################################
variable "mongodb_instance_type" {
  description = "Tipo de instancia EC2 para MongoDB."
  type        = string

  default = "t3.micro"
}

###############################################################
# Asociar IP pública
###############################################################
variable "mongodb_associate_public_ip" {
  description = "Indica si la instancia MongoDB tendrá una IP pública."
  type        = bool

  default = true
}

###############################################################
# Tamaño del volumen raíz
###############################################################
variable "mongodb_root_volume_size" {
  description = "Tamaño (GB) del volumen raíz de la instancia MongoDB."
  type        = number

  default = 20
}

###############################################################
# Tipo del volumen raíz
###############################################################
variable "mongodb_root_volume_type" {
  description = "Tipo de volumen EBS para la instancia MongoDB."
  type        = string

  default = "gp3"
}

###############################################################
# Eliminar volumen al destruir la instancia
###############################################################
variable "mongodb_delete_on_termination" {
  description = "Indica si el volumen raíz será eliminado al destruir la instancia."
  type        = bool

  default = true
}

###############################################################
# Versión de Ubuntu
###############################################################
variable "ubuntu_codename" {
  description = "Versión de Ubuntu LTS utilizada para buscar la AMI."
  type        = string

  default = "noble"
}

###############################################################
# Nombre de la instancia Web
###############################################################
variable "web_instance_name" {
  description = "Nombre de la instancia EC2 para el servidor Web."
  type        = string
}

###############################################################
# Tipo de instancia Web
###############################################################
variable "web_instance_type" {
  description = "Tipo de instancia EC2 para el servidor Web."
  type        = string

  default = "t3.micro"
}

###############################################################
# Asociar IP pública
###############################################################
variable "web_associate_public_ip" {
  description = "Indica si el servidor Web tendrá una IP pública."
  type        = bool

  default = true
}

###############################################################
# Tamaño del volumen raíz
###############################################################
variable "web_root_volume_size" {
  description = "Tamaño (GB) del volumen raíz del servidor Web."
  type        = number

  default = 20
}

###############################################################
# Tipo del volumen raíz
###############################################################
variable "web_root_volume_type" {
  description = "Tipo de volumen EBS para el servidor Web."
  type        = string

  default = "gp3"
}

###############################################################
# Eliminar volumen al destruir
###############################################################
variable "web_delete_on_termination" {
  description = "Indica si el volumen raíz será eliminado al destruir la instancia."
  type        = bool

  default = true
}

###############################################################
# Puerto de la aplicación
###############################################################
variable "web_app_port" {
  description = "Puerto donde se ejecutará la aplicación Node.js."
  type        = number

  default = 3000
}