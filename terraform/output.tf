output "ec2_ip" {
  description = "Public IP address of the web server instance"
  value       = aws_instance.web.public_ip
}

output "ec2_instance_id" {
  description = "ID of the web server instance"
  value       = aws_instance.web.id
}
