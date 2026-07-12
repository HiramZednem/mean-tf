###############################################################
# Archivo.......: outputs.tf
# Módulo........: mongodb
# Proyecto......: Terraform MEAN Stack
# Autor.........: Carlos Hiram Culebro Mendez, Hugo Eloy Vargas Escorcia, Martin Ramirez Aboytes, Elizabeth Angulo Pizan
# Curso.........: Maestría en DevOps - Herramientas DevOps - Ejercicio Grupal
# Última actualización:
#   Julio 2026
###############################################################

###############################################################
# ID de la instancia
###############################################################
output "instance_id" {
  description = "Identificador de la instancia EC2 de MongoDB."
  value       = aws_instance.mongodb.id
}

###############################################################
# Dirección IP privada
###############################################################

output "private_ip" {
  description = "Dirección IP privada de la instancia MongoDB."
  value       = aws_instance.mongodb.private_ip
}

###############################################################
# Dirección IP pública
###############################################################

output "public_ip" {
  description = "Dirección IP pública de la instancia MongoDB."
  value       = aws_instance.mongodb.public_ip
}

###############################################################
# DNS público
###############################################################

output "public_dns" {
  description = "Nombre DNS público de la instancia MongoDB."
  value       = aws_instance.mongodb.public_dns
}