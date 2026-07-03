output "alb_dns_name" {
  description = "External application URL"
  value       = "http://${aws_lb.main.dns_name}"
}
