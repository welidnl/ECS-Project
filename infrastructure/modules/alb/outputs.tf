output "aws_lb" {
  value = aws_lb.application-lb
}

output "alb_dns_name" {
  value = aws_lb.application-lb.dns_name
}

output "alb_zone_id" {
  value = aws_lb.application-lb.zone_id
}

output "alb-sg-id" {
  value = aws_security_group.alb-sg.id
}

output "target-group-arn" {
  value = aws_lb_target_group.target-group.arn
}
