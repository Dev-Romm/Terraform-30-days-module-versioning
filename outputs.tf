output "alb_dns_name" {
  value       = aws_lb.example.dns_name
  description = "The domain name of the load balancer"
}

output "asg_name" {
  value       = aws_autoscaling_group.example.name
  description = "The name of the Auto Scaling Group"
}

# GOTCHA 3 SOLUTION: Granular outputs for specific resources
# WRONG approach: Callers should NOT do: depends_on = [module.webserver_cluster]
# This forces Terraform to recreate the ENTIRE module when dependencies change
# CORRECT approach: Expose granular outputs so callers depend only on what they need
output "security_group_id" {
  value       = aws_security_group.alb.id
  description = "The ID of the ALB security group. Use this output for depends_on instead of the entire module"
}

output "launch_template_id" {
  value       = aws_launch_template.example.id
  description = "The ID of the launch template used by the ASG"
}

output "launch_template_latest_version" {
  value       = aws_launch_template.example.latest_version_number
  description = "The latest version number of the launch template"
}

output "alb_arn" {
  value       = aws_lb.example.arn
  description = "The ARN of the load balancer"
}

output "target_group_arn" {
  value       = aws_lb_target_group.example.arn
  description = "The ARN of the target group"
}