variable "db_passwd" {
  type = string
  default = "sdfwefew34322d3##"
}

locals {
  WordPress_Instances = {
    "instance1" = aws_instance.wordpress_instance_1.id,
    "instance2" = aws_instance.wordpress_instance_2.id
  }
}