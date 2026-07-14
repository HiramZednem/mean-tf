###############################################################
# Archivo.......: ejercicio3.tf
# Proyecto......: Terraform MEAN Stack - Ejercicio 3
# Descripción...: Recursos específicos requeridos para el Ejercicio 3
#                 (Instancia Apache, Target Group y ALB dedicado)
###############################################################

data "aws_ami" "ubuntu_ejercicio3" {
  most_recent = true
  owners      = ["099720109477"] # Owner oficial de Canonical/Ubuntu

  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd-gp3/ubuntu-noble-24.04-amd64-server-*"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }
}
###############################################################
Instancia de cómputo dedicada a Apache para el Ejercicio 3
###############################################################


resource "aws_instance" "apache" {
  ami                         = data.aws_ami.ubuntu_ejercicio3.id
  instance_type               = "t3.micro"
  subnet_id                   = local.subnet_id
  key_name                    = aws_key_pair.this.key_name
  vpc_security_group_ids      = [module.security.web_sg_id]
  associate_public_ip_address = true

  # Script de aprovisionamiento para instalar Apache
  user_data = <<-EOF
              #!/bin/bash
              apt-get update -y
              apt-get install apache2 -y
              systemctl start apache2
              systemctl enable apache2
              echo "<h1>Hola desde Apache - Ejercicio 3 (Equipo: Carlos, Hugo, Martin, Elizabeth, Hugo)</h1>" > /var/www/html/index.html
              EOF

  tags = {
    Name = "${var.project_name}-apache-ej3"
  }
}
###############################################################
 Grupo de Destino (Target Group) solicitado por la rúbrica
###############################################################

resource "aws_lb_target_group" "tg_equipo" {
  name     = "tg-equipo-apache"
  port     = 80
  protocol = "HTTP"
  vpc_id   = local.vpc_id

  health_check {
    path                = "/"
    protocol            = "HTTP"
    matcher             = "200"
    interval            = 30
    timeout             = 5
    healthy_threshold   = 3
    unhealthy_threshold = 3
  }

  tags = {
    Name = "tg-equipo-apache"
  }
}
###############################################################
Asociación de la instancia Apache con el Target Group
###############################################################

resource "aws_lb_target_group_attachment" "tg_attach" {
  target_group_arn = aws_lb_target_group.tg_equipo.arn
  target_id        = aws_instance.apache.id
  port             = 80
}
###############################################################
Balanceador de Carga de Aplicación (ALB) público
###############################################################

resource "aws_lb" "alb_ejercicio3" {
  name               = "alb-ejercicio3"
  internal           = false
  load_balancer_type = "application"
  security_groups    = [module.security.alb_sg_id] # Usamos el grupo de seguridad diseñado para ALBs
  subnets            = local.subnet_ids

  enable_deletion_protection = false

  tags = {
    Name = "alb-ejercicio3"
  }
}
###############################################################
 (Listener) en el puerto 80
###############################################################
resource "aws_lb_listener" "http_listener" {
  load_balancer_arn = aws_lb.alb_ejercicio3.arn
  port              = "80"
  protocol          = "HTTP"

  default_action {
    type             = "forward"
    target_group_arn = aws_lb_target_group.tg_equipo.arn
  }
}
