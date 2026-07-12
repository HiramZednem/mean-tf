###############################################################
# Archivo.......: versions.tf
# Proyecto......: Terraform MEAN Stack
# Autor.........: Carlos Hiram Culebro Mendez, Hugo Eloy Vargas Escorcia, Martin Ramirez Aboytes, Elizabeth Angulo Pizan
# Curso.........: Maestría en DevOps - Herramientas DevOps - Ejercicio Grupal
# Última actualización:
#   Julio 2026
###############################################################
terraform {
  required_version = ">= 1.6.0"
  required_providers {

    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.4"
    }

    tls = {
      source  = "hashicorp/tls"
      version = "~> 4.0"
    }

  }

}