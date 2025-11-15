output "ec2_instance_1_private_ip" {
  value = aws_instance.wordpress_instance_1.private_ip
}
output "ec2_instance_1_public_ip" {
  value = aws_instance.wordpress_instance_1.public_ip
}

output "ec2_instance_2_private_ip" {
  value = aws_instance.wordpress_instance_2.private_ip
}
output "ec2_instance_2_public_ip" {
  value = aws_instance.wordpress_instance_2.public_ip
}

output "wordpress_lb_dns_name" {
  value = aws_lb.wordpress_lb.dns_name
}