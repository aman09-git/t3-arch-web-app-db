
output "waf_arn" {
  value = aws_wafv2_web_acl.t3_arch_waf.arn
}

output "waf_id" {
  value = aws_wafv2_web_acl.t3_arch_waf.id
}
