
output "hosted_zone_id" {
  value = aws_route53_zone.t3_arch_zone.zone_id
}

output "hosted_zone_name" {
  value = aws_route53_zone.t3_arch_zone.name
}

output "application_fqdn" {
  value = aws_route53_record.alb_alias.fqdn
}

output "alb_dns_name" {
  value = aws_route53_record.alb_alias.fqdn
}
