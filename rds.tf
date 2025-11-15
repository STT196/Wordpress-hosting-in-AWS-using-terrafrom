resource "aws_db_instance" "wordpress_db" {
  allocated_storage      = 10
  engine                 = "mysql"
  engine_version         = "8.0"
  db_name                = "wordpress_db"
  instance_class         = "db.t2.micro"
  username               = "admin"
  password               = var.db_passwd
  skip_final_snapshot    = true
  vpc_security_group_ids = [aws_security_group.wordpress_db_sg.id]
}

resource "aws_security_group" "wordpress_db_sg" {
  name        = "wordpress_db_sg"
  description = "Security group for WordPress RDS instance"
  vpc_id      = aws_vpc.wordpress_vpc.id

  ingress {
    from_port       = 3306
    to_port         = 3306
    protocol        = "tcp"
    security_groups = [aws_security_group.wordpress_sg.id]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}
