output "public_ip" {
  value       = aws_instance.monitor.public_ip
  description = "Public IPv4 address of the EC2 instance"
}

output "ssh_command" {
  value       = "ssh -i ~/.ssh/YOUR_KEY.pem ubuntu@${aws_instance.monitor.public_ip}"
  description = "Example SSH command (replace with your private key path)"
}
