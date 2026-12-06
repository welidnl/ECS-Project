resource "aws_lb" "application-lb" {
  name               = "${var.project-name}-alb"
  internal           = false
  load_balancer_type = "application"
  security_groups    = [aws_security_group.http-https-access.id]
  subnets            = [var.subnet1-id, var.subnet2-id]

  enable_deletion_protection = false
}

resource "aws_lb_target_group" "target-group" {
  name        = "${var.project-name}-tg"
  port        = 8080
  protocol    = "HTTP"
  vpc_id      = var.vpc_id
  target_type = "ip"
}

resource "aws_lb_listener" "http" {
  load_balancer_arn = aws_lb.application-lb.arn
  port              = "80"
  protocol          = "HTTP"
  certificate_arn   = var.aws_acm_certificate

  tags = {
    name = "${var.project-name}-http-listener"
  }

  default_action {
    type             = "forward"
    target_group_arn = aws_lb_target_group.target-group.arn
  }
}

resource "aws_lb_listener" "https" {
  load_balancer_arn = aws_lb.application-lb.arn
  port              = "443"
  protocol          = "HTTPS"
  certificate_arn   = var.aws_acm_certificate

  tags = {
    name = "${var.project-name}-https-listener"
  }

  default_action {
    type             = "forward"
    target_group_arn = aws_lb_target_group.target-group.arn
  }
}

resource "aws_security_group" "alb-sg" {
  name   = "alb-sg"
  vpc_id = var.vpc_id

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
    description     = "Forward to app on 8080"
    from_port       = 8080
    to_port         = 8080
    protocol        = "-1"
    cidr_blocks     = ["0.0.0.0/0"]
    security_groups = [var.app-sg]
  }
}


