output "vpc_id" {
  description = "ID der Projekt-VPC."
  value       = aws_vpc.main.id
}

output "public_subnet_ids" {
  description = "IDs der beiden oeffentlichen Subnetze."
  value = [
    aws_subnet.public_a.id,
    aws_subnet.public_b.id
  ]
}

output "public_subnet_availability_zones" {
  description = "Availability Zones der beiden oeffentlichen Subnetze."
  value = [
    aws_subnet.public_a.availability_zone,
    aws_subnet.public_b.availability_zone
  ]
}

output "alb_security_group_id" {
  description = "Security Group des Application Load Balancers."
  value       = aws_security_group.alb.id
}

output "web_security_group_id" {
  description = "Security Group der EC2-Webserver."
  value       = aws_security_group.web.id
}

output "web_launch_template_id" {
  description = "ID des Launch Templates fuer die Webserver."
  value       = aws_launch_template.web.id
}

output "web_ami_id" {
  description = "Verwendetes Amazon Linux 2023 AMI."
  value       = data.aws_ami.amazon_linux_2023.id
}

output "load_balancer_dns_name" {
  description = "Oeffentliche DNS-Adresse des Application Load Balancers."
  value       = aws_lb.web.dns_name
}

output "website_url_via_alb" {
  description = "URL fuer den ersten Test der Hello-World-Webseite."
  value       = "http://${aws_lb.web.dns_name}"
}

output "autoscaling_group_name" {
  description = "Name der Auto Scaling Group fuer die Webserver."
  value       = aws_autoscaling_group.web.name
}

output "cloudfront_domain_name" {
  description = "Globale CloudFront-Domain der Webanwendung."
  value       = aws_cloudfront_distribution.web.domain_name
}

output "website_url_via_cloudfront" {
  description = "Globale HTTPS-URL der Webanwendung ueber CloudFront."
  value       = "https://${aws_cloudfront_distribution.web.domain_name}"
}