###############################################################
# Archivo.......: outputs.tf
# Módulo........: security
# Proyecto......: Terraform MEAN Stack
# Autor.........: Carlos Hiram Culebro Mendez, Hugo Eloy Vargas Escorcia, Martin Ramirez Aboytes, Elizabeth Angulo Pizan
# Curso.........: Maestría en DevOps - Herramientas DevOps - Ejercicio Grupal
# Última actualización:
#   Julio 2026
###############################################################

###############################################################
# ID del Security Group del balanceador
###############################################################
output "alb_sg_id" {
  description = "Identificador del Security Group utilizado por el balanceador de carga."
  value       = aws_security_group.alb.id
}

###############################################################
# ID del Security Group del servidor Web
###############################################################
output "web_sg_id" {
  description = "Identificador del Security Group utilizado por el servidor Web."
  value       = aws_security_group.web.id
}

###############################################################
# ID del Security Group de MongoDB
###############################################################
output "mongodb_sg_id" {
  description = "Identificador del Security Group utilizado por MongoDB."
  value       = aws_security_group.mongodb.id
}