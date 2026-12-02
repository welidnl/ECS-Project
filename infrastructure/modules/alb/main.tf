resource "aws_lb" "project-alb" {
  name               = "${var.project-name}-alb"
  internal           = false
  load_balancer_type = "application"
  security_groups    = [aws_security_group.http-https-access.id]
  subnets            = [var.subnet1_id.id, var.subnet2_id.id]

  enable_deletion_protection = true
}

resource "aws_lb_target_group" "project-tg" {
  name        = "${var.project-name}-tg"
  port        = 80
  protocol    = "HTTP"
  vpc_id      = var.project-vpc.id
  target_type = "ip"
}

resource "aws_lb_listener" "http" {
  load_balancer_arn = aws_lb.project-alb.arn
  port              = "80"
  protocol          = "HTTP"
  certificate_arn   = var.aws_acm_certificate

  default_action {
    type             = "forward"
    target_group_arn = aws_lb_target_group.project-tg.arn
  }
}

resource "aws_lb_listener" "https" {
  load_balancer_arn = aws_lb.project-alb.arn
  port              = "443"
  protocol          = "HTTPS"
  certificate_arn   = var.aws_acm_certificate

  default_action {
    type             = "forward"
    target_group_arn = aws_lb_target_group.project-tg.arn
  }
}

resource "aws_security_group" "http-https-access" {
  name   = "http-https-sg"
  vpc_id = var.project-vpc

  ingress {
    description = "Allow HTTP from anywhere"
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    description = "Allow HTTPS from anywhere"
    from_port   = 443
    to_port     = 443
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    description = "All outbound authorised"
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}


