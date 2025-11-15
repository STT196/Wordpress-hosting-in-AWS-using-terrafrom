resource "aws_lb" "wordpress_lb" {
  name                       = "wordpresslb"
  internal                   = false
  load_balancer_type         = "application"
  security_groups            = [aws_security_group.wordpress_lb_sg.id]
  subnets                    = [aws_subnet.public_1.id, aws_subnet.public_2.id]
  enable_deletion_protection = false
  tags = {
    Name = "WordPress_Load_Balancer"
  }
}

resource "aws_lb_target_group" "wordpress_tg" {
  name     = "wordpresstg"
  port     = 80
  protocol = "HTTP"
  vpc_id   = aws_vpc.wordpress_vpc.id
}

resource "aws_lb_target_group_attachment" "wordpress_tg_attachment" {
  for_each         = local.WordPress_Instances
  target_group_arn = aws_lb_target_group.wordpress_tg.arn
  target_id        = each.value
  port             = 80
  depends_on = [
    aws_instance.wordpress_instance_1,
    aws_instance.wordpress_instance_2,
    aws_lb_target_group.wordpress_tg
  ]

}

resource "aws_lb_listener" "wordpress_lb_listener" {
  load_balancer_arn = aws_lb.wordpress_lb.arn
  port              = "80"
  protocol          = "HTTP"
  default_action {
    type             = "forward"
    target_group_arn = aws_lb_target_group.wordpress_tg.arn
  }
}

resource "aws_security_group" "wordpress_lb_sg" {
  name        = "wordpress_lb_sg"
  description = "Security group for WordPress Load Balancer"
  vpc_id      = aws_vpc.wordpress_vpc.id

  ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]

  }
}
