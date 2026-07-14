###############################################################
# Archivo.......: outputs.tf
# Proyecto......: Terraform MEAN Stack
# Autor.........: Carlos Hiram Culebro Mendez, Hugo Eloy Vargas Escorcia, Martin Ramirez Aboytes, Elizabeth Angulo Pizan
# Curso.........: Maestría en DevOps - Herramientas DevOps - Ejercicio Grupal
# Última actualización:
#   Julio 2026
###############################################################

###############################################################
# Salidas - MongoDB
###############################################################

###############################################################
# Dirección IP privada del servidor MongoDB
###############################################################
output "mongodb_private_ip" {
  description = "Dirección IP privada del servidor MongoDB."
  value       = module.mongodb.private_ip
}

###############################################################
# Dirección IP pública del servidor MongoDB
###############################################################
output "mongodb_public_ip" {
  description = "Dirección IP pública del servidor MongoDB (o IP pública asignada al NAT/EIP si aplica)."
  value       = module.mongodb.public_ip
}

###############################################################
# DNS público del servidor MongoDB
###############################################################
output "mongodb_public_dns" {
  description = "Nombre DNS público del servidor MongoDB."
  value       = module.mongodb.public_dns
}


###############################################################
# Salidas - Web
###############################################################

###############################################################
# Dirección IP pública del servidor Web
###############################################################
output "web_public_ip" {
  description = "Dirección IP pública del servidor Web."
  value       = module.web.public_ip
}

###############################################################
# Dirección IP privada del servidor Web
###############################################################
output "web_private_ip" {
  description = "Dirección IP privada del servidor Web."
  value       = module.web.private_ip
}

###############################################################
# DNS público del servidor Web
###############################################################
output "web_public_dns" {
  description = "Nombre DNS público del servidor Web."
  value       = module.web.public_dns
}

###############################################################
# Salidas - Balanceador
###############################################################

###############################################################
# DNS del balanceador de carga
###############################################################
output "load_balancer_dns_name" {
  description = "DNS del balanceador de carga público."
  value       = aws_lb.web.dns_name
}