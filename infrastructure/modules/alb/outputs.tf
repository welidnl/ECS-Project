output "aws_lb" {
  value = aws_lb.project-alb
}

output "alb_dns_name" {
  value = aws_lb.project-alb.dns_name
}

output "alb_zone_id" {
  value = aws_lb.project-alb.zone_id
}
