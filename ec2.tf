resource "aws_instance" "wordpress_instance_1" {
  ami                         = "ami-07ff62358b87c7116"
  instance_type               = "t2.micro"
  key_name                    = aws_key_pair.wordpress_key_pair.key_name
  vpc_security_group_ids      = [aws_security_group.wordpress_sg.id]
  subnet_id                   = aws_subnet.public_1.id
  associate_public_ip_address = true
  tags = {
    Name = "WordPress_Instance_1"
  }
  user_data = file("ec2_user_data.sh")
}
resource "aws_instance" "wordpress_instance_2" {
  ami                         = "ami-07ff62358b87c7116"
  instance_type               = "t2.micro"
  key_name                    = aws_key_pair.wordpress_key_pair.key_name
  vpc_security_group_ids      = [aws_security_group.wordpress_sg.id]
  subnet_id                   = aws_subnet.public_2.id
  associate_public_ip_address = true
  tags = {
    Name = "WordPress_Instance_2"
  }
  user_data = file("ec2_user_data.sh")
  
}

resource "aws_security_group" "wordpress_sg" {
  name = "wordpress_security_group"
  description = "Security group for WordPress instances"
  vpc_id = aws_vpc.wordpress_vpc.id

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }
  ingress {
    from_port   = 8
    to_port     = 0
    protocol    = "icmp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
    security_groups = [aws_security_group.wordpress_lb_sg.id]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

}
