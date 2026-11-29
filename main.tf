### VPC 1 Arcitechture

resource "aws_vpc" "test_1" {
  cidr_block           = var.vpc_cidrs[0]
  instance_tenancy     = "default"
  enable_dns_hostnames = true
  enable_dns_support   = true

  tags = {
    "Name" = "VPC 1"
  }
}

resource "aws_internet_gateway" "test_gw_1" {
  vpc_id = aws_vpc.test_1.id

  tags = {
    "Name" = "IGW 1"
  }
}

resource "aws_subnet" "subnet_1" {
  vpc_id            = aws_vpc.test_1.id
  cidr_block        = var.subnet_cidrs[0]
  availability_zone = var.subnet_azs[0]

  map_public_ip_on_launch = true

  tags = {
    "Name" = "Subnet 1a"
  }
}

resource "aws_route_table" "vpc1_rt" {
  vpc_id = aws_vpc.test_1.id

  route {
    cidr_block = var.all_traffic
    gateway_id = aws_internet_gateway.test_gw_1.id
  }

  tags = {
    "Name" = "Public RT 1"
  }
}

resource "aws_route_table_association" "rt_1" {
  subnet_id      = aws_subnet.subnet_1.id
  route_table_id = aws_route_table.vpc1_rt.id
}

## VPC 2 Arcitechture

resource "aws_vpc" "test_2" {
  cidr_block           = var.vpc_cidrs[1]
  instance_tenancy     = "default"
  enable_dns_hostnames = true
  enable_dns_support   = true

  tags = {
    "Name" = "VPC 2"
  }
}

resource "aws_internet_gateway" "test_gw_2" {
  vpc_id = aws_vpc.test_2.id

  tags = {
    "Name" = "IGW 2"
  }
}

resource "aws_subnet" "subnet_2" {
  vpc_id            = aws_vpc.test_2.id
  cidr_block        = var.subnet_cidrs[1]
  availability_zone = var.subnet_azs[1]

  map_public_ip_on_launch = true

  tags = {
    "Name" = "Subnet 2b"
  }
}

resource "aws_route_table" "vpc2_rt" {
  vpc_id = aws_vpc.test_2.id

  route {
    cidr_block = var.all_traffic
    gateway_id = aws_internet_gateway.test_gw_2.id
  }

  tags = {
    "Name" = "Public RT 2"
  }
}

resource "aws_route_table_association" "rt_2" {
  subnet_id      = aws_subnet.subnet_2.id
  route_table_id = aws_route_table.vpc2_rt.id
}

## VPC 3 Arcitechture

resource "aws_vpc" "test_3" {
  cidr_block           = var.vpc_cidrs[2]
  instance_tenancy     = "default"
  enable_dns_hostnames = true
  enable_dns_support   = true

  tags = {
    "Name" = "VPC 3"
  }
}

resource "aws_internet_gateway" "test_gw_3" {
  vpc_id = aws_vpc.test_3.id

  tags = {
    "Name" = "IGW 3"
  }
}

resource "aws_subnet" "subnet_3" {
  vpc_id            = aws_vpc.test_3.id
  cidr_block        = var.subnet_cidrs[2]
  availability_zone = var.subnet_azs[2]

  map_public_ip_on_launch = true

  tags = {
    "Name" = "Subnet 3c"
  }
}

resource "aws_route_table" "vpc3_rt" {
  vpc_id = aws_vpc.test_3.id

  route {
    cidr_block = var.all_traffic
    gateway_id = aws_internet_gateway.test_gw_3.id
  }

  tags = {
    "Name" = "Public RT 3"
  }
}

resource "aws_route_table_association" "rt_3" {
  subnet_id      = aws_subnet.subnet_3.id
  route_table_id = aws_route_table.vpc3_rt.id
}

resource "aws_instance" "ec2_1" {
  subnet_id              = aws_subnet.subnet_1.id
  vpc_security_group_ids = [aws_security_group.vpc1.id]
  ami                    = var.ami
  instance_type          = var.instance_type
  key_name               = var.key_name

  associate_public_ip_address = true

  tags = {
    "Name" = "EC2 1"

  }
  user_data = file("${path.module}/user_data.sh")

}

resource "aws_instance" "ec2_2" {
  subnet_id              = aws_subnet.subnet_2.id
  vpc_security_group_ids = [aws_security_group.vpc2.id]
  ami                    = var.ami
  instance_type          = var.instance_type
  key_name               = var.key_name

  associate_public_ip_address = true

  tags = {
    "Name" = "EC2 2"

  }
  user_data = file("${path.module}/user_data.sh")

}

resource "aws_instance" "ec2_3" {
  subnet_id              = aws_subnet.subnet_3.id
  vpc_security_group_ids = [aws_security_group.vpc3.id]
  ami                    = var.ami
  instance_type          = var.instance_type
  key_name               = var.key_name

  associate_public_ip_address = true

  tags = {
    "Name" = "EC2 3"

  }
  user_data = file("${path.module}/user_data.sh")

}

