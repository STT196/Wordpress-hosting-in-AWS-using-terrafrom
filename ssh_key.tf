resource "tls_private_key" "wordpress_ec2_key" {
  algorithm = "RSA"
  rsa_bits  = 4096
}

resource "aws_key_pair" "wordpress_key_pair" {
  key_name   = "wordpress_key_pair"
  public_key = tls_private_key.wordpress_ec2_key.public_key_openssh
}

resource "local_file" "private-key" {
    content  = tls_private_key.wordpress_ec2_key.private_key_pem
    filename = "./wordpress_key_pair.pem"
    file_permission = "0600"
}
