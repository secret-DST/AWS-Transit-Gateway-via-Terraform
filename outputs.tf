output "vpc1_ec2_public_ip" {
  description = "displays the public ip of the instance in VPC 1"
  value       = aws_instance.ec2_1.public_ip
}

output "vpc2_ec2_public_ip" {
  description = "displays the public ip of the instance in VPC 2"
  value       = aws_instance.ec2_2.public_ip
}

output "vpc3_ec2_public_ip" {
  description = "displays the public ip of the instance in VPC 3"
  value       = aws_instance.ec2_3.public_ip
}