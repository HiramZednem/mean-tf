###############################################################
# Archivo.......: data.tf
# Módulo........: mongodb
# Proyecto......: Terraform MEAN Stack
# Autor.........: Carlos Hiram Culebro Mendez, Hugo Eloy Vargas Escorcia, Martin Ramirez Aboytes, Elizabeth Angulo Pizan
# Curso.........: Maestría en DevOps - Herramientas DevOps - Ejercicio Grupal
# Última actualización:
#   Julio 2026
###############################################################

###############################################################
# AMI oficial Ubuntu Server LTS
###############################################################

data "aws_ami" "ubuntu" {
  most_recent = true
  owners = [
    "099720109477"
  ]
  filter {
    name = "name"
    values = [
      "ubuntu/images/hvm-ssd-gp3/ubuntu-${var.ubuntu_codename}-24.04-amd64-server-*"
    ]
  }
  filter {
    name = "architecture"
    values = [
      "x86_64"
    ]
  }
  filter {
    name = "virtualization-type"
    values = [
      "hvm"
    ]
  }
}