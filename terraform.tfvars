###############################################################
# Archivo.......: terraform.tfvars
# Proyecto......: Terraform MEAN Stack
# Autor.........: Carlos Hiram Culebro Mendez, Hugo Eloy Vargas Escorcia, Martin Ramirez Aboytes, Elizabeth Angulo Pizan
# Curso.........: Maestría en DevOps - Herramientas DevOps - Ejercicio Grupal
# Última actualización:
#   Julio 2026
###############################################################

###############################################################
# Configuración General
###############################################################

aws_region      = "mx-central-1"
project_name    = "terraform-ms"
environment     = "Dev"
key_name        = "mra_p1_e1_hdo"
my_ip           = "187.190.153.133/32"
vpc_id          = "vpc-021957d363cf3de84"
subnet_id       = "subnet-002d2b39358a4a89f"
ubuntu_codename = "noble"

###############################################################
# Configuración MongoDB
###############################################################
mongodb_instance_name         = "mongodb-server"
mongodb_instance_type         = "t3.micro"
mongodb_associate_public_ip   = true
mongodb_root_volume_size      = 20
mongodb_root_volume_type      = "gp3"
mongodb_delete_on_termination = true

###############################################################
# Configuración Web
###############################################################
web_instance_name         = "web-server"
web_instance_type         = "t3.micro"
web_associate_public_ip   = true
web_root_volume_size      = 20
web_root_volume_type      = "gp3"
web_delete_on_termination = true
web_app_port              = 3000