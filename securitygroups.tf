resource "aws_security_group" "vpc1" {
  vpc_id = aws_vpc.test_1.id

  name        = "VPC 1 SG"
  description = "Allows HTTP and SSH"

  ingress {
    from_port   = 22
    protocol    = "TCP"
    to_port     = 22
    cidr_blocks = [var.all_traffic]
  }

  ingress {
    from_port   = 80
    protocol    = "TCP"
    to_port     = 80
    cidr_blocks = [var.all_traffic]
  }

  egress {
    from_port   = 0
    protocol    = "-1"
    to_port     = 0
    cidr_blocks = [var.all_traffic]
  }
}

resource "aws_security_group" "vpc2" {
  vpc_id = aws_vpc.test_2.id

  name        = "VPC 2 SG"
  description = "Allows HTTP and SSH"

  ingress {
    from_port   = 22
    protocol    = "TCP"
    to_port     = 22
    cidr_blocks = [var.all_traffic]
  }

  ingress {
    from_port   = 80
    protocol    = "TCP"
    to_port     = 80
    cidr_blocks = [var.all_traffic]
  }

  egress {
    from_port   = 0
    protocol    = "-1"
    to_port     = 0
    cidr_blocks = [var.all_traffic]
  }
}

resource "aws_security_group" "vpc3" {
  vpc_id = aws_vpc.test_3.id

  name        = "VPC 3 SG"
  description = "Allows HTTP and SSH"

  ingress {
    from_port   = 22
    protocol    = "TCP"
    to_port     = 22
    cidr_blocks = [var.all_traffic]
  }

  ingress {
    from_port   = 80
    protocol    = "TCP"
    to_port     = 80
    cidr_blocks = [var.all_traffic]
  }

  egress {
    from_port   = 0
    protocol    = "-1"
    to_port     = 0
    cidr_blocks = [var.all_traffic]
  }
}