###############################################################
# Archivo.......: main.tf
# Proyecto......: Terraform MEAN Stack
# Autor.........: Carlos Hiram Culebro Mendez, Hugo Eloy Vargas Escorcia, Martin Ramirez Aboytes, Elizabeth Angulo Pizan
# Curso.........: Maestría en DevOps - Herramientas DevOps - Ejercicio Grupal
# Última actualización:
#   Julio 2026
###############################################################

####################################################
# Red base para el despliegue
####################################################
resource "tls_private_key" "ssh" {
  algorithm = "RSA"
  rsa_bits  = 2048
}

resource "aws_key_pair" "this" {
  key_name   = var.key_name
  public_key = tls_private_key.ssh.public_key_openssh

  tags = {
    Name = var.key_name
  }
}

data "aws_availability_zones" "available" {
  state = "available"
}

resource "aws_vpc" "main" {
  cidr_block           = "10.10.0.0/16"
  enable_dns_support   = true
  enable_dns_hostnames = true

  tags = {
    Name = "${var.project_name}-vpc"
  }
}

resource "aws_subnet" "public" {
  vpc_id                  = aws_vpc.main.id
  cidr_block              = "10.10.1.0/24"
  availability_zone       = data.aws_availability_zones.available.names[0]
  map_public_ip_on_launch = true

  tags = {
    Name = "${var.project_name}-public-subnet-a"
  }
}

resource "aws_subnet" "public_b" {
  vpc_id                  = aws_vpc.main.id
  cidr_block              = "10.10.2.0/24"
  availability_zone       = data.aws_availability_zones.available.names[1]
  map_public_ip_on_launch = true

  tags = {
    Name = "${var.project_name}-public-subnet-b"
  }
}

resource "aws_internet_gateway" "main" {
  vpc_id = aws_vpc.main.id

  tags = {
    Name = "${var.project_name}-igw"
  }
}

resource "aws_route_table" "public" {
  vpc_id = aws_vpc.main.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.main.id
  }

  tags = {
    Name = "${var.project_name}-public-rt"
  }
}

resource "aws_route_table_association" "public" {
  subnet_id      = aws_subnet.public.id
  route_table_id = aws_route_table.public.id
}

resource "aws_route_table_association" "public_b" {
  subnet_id      = aws_subnet.public_b.id
  route_table_id = aws_route_table.public.id
}

locals {
  vpc_id     = aws_vpc.main.id
  subnet_id  = aws_subnet.public.id
  subnet_ids = [aws_subnet.public.id, aws_subnet.public_b.id]
}

####################################################
# Módulo de Seguridad
####################################################
module "security" {
  source       = "./modules/security"
  project_name = var.project_name
  vpc_id       = local.vpc_id
  my_ip        = var.my_ip
}

####################################################
# Módulo MongoDB
####################################################
module "mongodb" {
  source = "./modules/mongodb"

  project_name          = var.project_name
  instance_name         = var.mongodb_instance_name
  instance_type         = var.mongodb_instance_type
  subnet_id             = local.subnet_id
  key_name              = aws_key_pair.this.key_name
  security_group_id     = module.security.mongodb_sg_id
  associate_public_ip   = var.mongodb_associate_public_ip
  root_volume_size      = var.mongodb_root_volume_size
  root_volume_type      = var.mongodb_root_volume_type
  delete_on_termination = var.mongodb_delete_on_termination
  ubuntu_codename       = var.ubuntu_codename
}

####################################################
# Módulo Web
####################################################
module "web" {
  source = "./modules/web"

  project_name          = var.project_name
  instance_name         = var.web_instance_name
  instance_type         = var.web_instance_type
  subnet_id             = local.subnet_id
  key_name              = aws_key_pair.this.key_name
  security_group_id     = module.security.web_sg_id
  associate_public_ip   = var.web_associate_public_ip
  root_volume_size      = var.web_root_volume_size
  root_volume_type      = var.web_root_volume_type
  delete_on_termination = var.web_delete_on_termination
  ubuntu_codename       = var.ubuntu_codename
  web_app_port          = var.web_app_port
  mongodb_host          = module.mongodb.private_ip
}

####################################################
# Balanceador de carga
####################################################
resource "aws_lb" "web" {
  name               = "${var.project_name}-web-lb"
  internal           = false
  load_balancer_type = "application"
  security_groups    = [module.security.alb_sg_id]
  subnets            = local.subnet_ids

  tags = {
    Name = "${var.project_name}-web-lb"
  }
}

resource "aws_lb_target_group" "web" {
  name     = "${var.project_name}-web-tg"
  port     = 80
  protocol = "HTTP"
  vpc_id   = local.vpc_id

  health_check {
    path                = "/health"
    protocol            = "HTTP"
    matcher             = "200"
    interval            = 30
    timeout             = 5
    healthy_threshold   = 2
    unhealthy_threshold = 2
  }
}

resource "aws_lb_target_group_attachment" "web" {
  target_group_arn = aws_lb_target_group.web.arn
  target_id        = module.web.instance_id
  port             = 80
}

resource "aws_lb_listener" "web" {
  load_balancer_arn = aws_lb.web.arn
  port              = 80
  protocol          = "HTTP"

  default_action {
    type             = "forward"
    target_group_arn = aws_lb_target_group.web.arn
  }
}