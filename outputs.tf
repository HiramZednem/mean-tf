###############################################################
# Archivo.......: outputs.tf
# Proyecto......: Terraform MEAN Stack
# Autor.........: Carlos Hiram Culebro Mendez, Hugo Eloy Vargas Escorcia, Martin Ramirez Aboytes, Elizabeth Angulo Pizan
# Curso.........: Maestría en DevOps - Herramientas DevOps - Ejercicio Grupal
# Última actualización:
#   Julio 2026
###############################################################

###############################################################
# Dirección IP pública del servidor Web
###############################################################
output "web_public_ip" {
  description = "Dirección IP pública del servidor Web."
  value       = module.web.public_ip
}

###############################################################
# DNS del balanceador de carga
###############################################################
output "load_balancer_dns_name" {
  description = "DNS del balanceador de carga público."
  value       = aws_lb.web.dns_name
}

###############################################################
# DNS público del servidor Web
###############################################################
output "web_public_dns" {
  description = "Nombre DNS público del servidor Web."
  value       = module.web.public_dns
}

###############################################################
# Dirección IP privada del servidor MongoDB
###############################################################
output "mongodb_private_ip" {
  description = "Dirección IP privada del servidor MongoDB."
  value       = module.mongodb.private_ip
}

###############################################################
# Security Group del servidor Web
###############################################################
output "web_security_group" {
  description = "ID del Security Group del servidor Web."
  value       = module.security.web_sg_id
}

###############################################################
# Security Group de MongoDB
###############################################################
output "mongodb_security_group" {
  description = "ID del Security Group de MongoDB."
  value       = module.security.mongodb_sg_id
}

###############################################################
# URL de Acceso para el Ejercicio 3
###############################################################
output "dns_balanceador_ejercicio3" {
  description = "Dirección web pública (DNS) asignada al balanceador de Apache del Ejercicio 3"
  value       = aws_lb.alb_ejercicio3.dns_name
}
