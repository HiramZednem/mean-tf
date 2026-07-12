###############################################################
# Archivo.......: outputs.tf
# Módulo........: web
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
  description = "Identificador de la instancia EC2 del servidor Web."
  value       = aws_instance.web.id
}

###############################################################
# Dirección IP privada
###############################################################

output "private_ip" {
  description = "Dirección IP privada de la instancia Web."
  value       = aws_instance.web.private_ip
}

###############################################################
# Dirección IP pública
###############################################################

output "public_ip" {
  description = "Dirección IP pública de la instancia Web."
  value       = aws_instance.web.public_ip
}

###############################################################
# DNS público
###############################################################

output "public_dns" {
  description = "Nombre DNS público asignado por AWS."
  value       = aws_instance.web.public_dns
}