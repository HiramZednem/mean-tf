###############################################################
# Archivo.......: main.tf
# Módulo........: mongodb
# Proyecto......: Terraform MEAN Stack
# Autor.........: Carlos Hiram Culebro Mendez, Hugo Eloy Vargas Escorcia, Martin Ramirez Aboytes, Elizabeth Angulo Pizan
# Curso.........: Maestría en DevOps - Herramientas DevOps - Ejercicio Grupal
# Última actualización:
#   Julio 2026
###############################################################

###############################################################
# Instancia EC2 MongoDB
###############################################################
resource "aws_instance" "mongodb" {
  ami           = data.aws_ami.ubuntu.id
  instance_type = var.instance_type
  subnet_id     = var.subnet_id
  key_name      = var.key_name
  vpc_security_group_ids = [
    var.security_group_id
  ]
  associate_public_ip_address = var.associate_public_ip
  user_data                   = file("${path.module}/userdata.sh")
  root_block_device {
    volume_size           = var.root_volume_size
    volume_type           = var.root_volume_type
    delete_on_termination = var.delete_on_termination
  }
  metadata_options {
    http_endpoint = "enabled"
    http_tokens   = "required"
  }
  tags = {
    Name = var.instance_name
  }
}