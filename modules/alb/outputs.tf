output "alb_id" {
  value = aws_lb.t3_arch_lb.id
}

output "alb_arn" {
  value = aws_lb.t3_arch_lb.arn
}

output "alb_dns_name" {
  value = aws_lb.t3_arch_lb.dns_name
}

output "target_group_arn" {
  value = aws_lb_target_group.t3_arch_tg.arn
}

output "alb_zone_id" {
  value = aws_lb.t3_arch_lb.zone_id

}

output "alb_arn_suffix" {
  value = aws_lb.t3_arch_lb.arn_suffix

}
