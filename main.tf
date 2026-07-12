###############################################################
# Archivo.......: main.tf
# Proyecto......: Terraform MEAN Stack
# Autor.........: Carlos Hiram Culebro Mendez, Hugo Eloy Vargas Escorcia, Martin Ramirez Aboytes, Elizabeth Angulo Pizan
# Curso.........: Maestría en DevOps - Herramientas DevOps - Ejercicio Grupal
# Última actualización:
#   Julio 2026
###############################################################

####################################################
# Módulo de Seguridad
####################################################
module "security" {
  source       = "./modules/security"
  project_name = var.project_name
  vpc_id       = var.vpc_id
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
  subnet_id             = var.subnet_id
  key_name              = var.key_name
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
  subnet_id             = var.subnet_id
  key_name              = var.key_name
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
  subnets            = [var.subnet_id]

  tags = {
    Name = "${var.project_name}-web-lb"
  }
}

resource "aws_lb_target_group" "web" {
  name     = "${var.project_name}-web-tg"
  port     = 80
  protocol = "HTTP"
  vpc_id   = var.vpc_id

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