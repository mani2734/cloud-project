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