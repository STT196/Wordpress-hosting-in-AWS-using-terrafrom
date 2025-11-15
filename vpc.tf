resource "aws_vpc" "wordpress_vpc" {
  cidr_block = "192.168.0.0/16"
  tags = {
    Name = "wordpress_VPC"
  }
}

resource "aws_subnet" "public_1" {
  vpc_id     = aws_vpc.wordpress_vpc.id
  cidr_block = "192.168.1.0/24"
  tags = {
    Name = "public_subnet_1"
    Type = "public"
  }
  map_public_ip_on_launch = true
}

resource "aws_subnet" "public_2" {
  vpc_id     = aws_vpc.wordpress_vpc.id
  cidr_block = "192.168.2.0/24"
  tags = {
    Name = "public_subnet_2"
    Type = "public"
  }
  map_public_ip_on_launch = true
}


resource "aws_internet_gateway" "wordpress_igw" {
  vpc_id = aws_vpc.wordpress_vpc.id
  tags = {
    Name = "wordpress_IGW"
  }
}

resource "aws_route_table" "public_rt" {
  vpc_id = aws_vpc.wordpress_vpc.id
  tags = {
    Name = "public_route_table"
  }
  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.wordpress_igw.id
  }
}

resource "aws_route_table_association" "public_1_assoc" {
  subnet_id      = aws_subnet.public_1.id
  route_table_id = aws_route_table.public_rt.id

}

resource "aws_route_table_association" "public_2_assoc" {
  subnet_id      = aws_subnet.public_2.id
  route_table_id = aws_route_table.public_rt.id

}

resource "aws_subnet" "private_1" {
  vpc_id     = aws_vpc.wordpress_vpc.id
  cidr_block = "192.168.3.0/24"
  tags = {
    Name = "private_subnet_1"
    Type = "private"
  }
}

resource "aws_eip" "nat" {
  domain = "vpc"
  tags = {
    Name = "nat_eip"
  }
}

resource "aws_nat_gateway" "nat_gw" {
  allocation_id = aws_eip.nat.id
  subnet_id     = aws_subnet.public_1.id
  tags = {
    Name = "nat_gateway"
  }
  depends_on = [ aws_internet_gateway.wordpress_igw ]
}

resource "aws_route_table" "private_rt" {
  vpc_id = aws_vpc.wordpress_vpc.id
    tags = {
        Name = "private_route_table"
    }
    route {
        cidr_block = "0.0.0.0/0"
        nat_gateway_id = aws_nat_gateway.nat_gw.id
    }
}

resource "aws_route_table_association" "private_1_assoc" {
    subnet_id = aws_subnet.private_1.id
    route_table_id = aws_route_table.private_rt.id
  
}
