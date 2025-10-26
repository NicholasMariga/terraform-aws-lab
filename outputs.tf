# Output the public IP of the EC2 instance
output "ec2_instance_public_ip" {
  value = aws_instance.slimteq_ec2_instance.public_ip
}