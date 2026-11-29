resource "aws_ec2_transit_gateway" "main_tgw" {
  description = "Transit Gateway to connect VPC 1, 2 and 3"

  amazon_side_asn                 = 64512
  auto_accept_shared_attachments  = "enable"
  default_route_table_association = "enable"
  default_route_table_propagation = "enable"

  dns_support      = "enable"
  vpn_ecmp_support = "enable"

  tags = {
    "Name" = "Main Transit Gateway"
  }
}

resource "aws_ec2_transit_gateway_vpc_attachment" "vpc1_attachment" {
  subnet_ids = [
    aws_subnet.subnet_1.id
  ]

  transit_gateway_id = aws_ec2_transit_gateway.main_tgw.id
  vpc_id             = aws_vpc.test_1.id

  tags = {
    "Name" = "VPC 1 TGW Attachment"
  }
}

resource "aws_ec2_transit_gateway_vpc_attachment" "vpc2_attachment" {
  subnet_ids = [
    aws_subnet.subnet_2.id
  ]

  transit_gateway_id = aws_ec2_transit_gateway.main_tgw.id
  vpc_id             = aws_vpc.test_2.id

  tags = {
    Name = "VPC 2 TGW Attachment"
  }
}

resource "aws_ec2_transit_gateway_vpc_attachment" "vpc3_attachment" {
  subnet_ids = [
    aws_subnet.subnet_3.id
  ]

  transit_gateway_id = aws_ec2_transit_gateway.main_tgw.id
  vpc_id             = aws_vpc.test_3.id

  tags = {
    "Name" = "VPC 3 TGW Atttachment"
  }
}
## VPC 1 ROUTES

resource "aws_route" "vpc1_to_vpc2" {
  route_table_id         = aws_route_table.vpc1_rt.id
  destination_cidr_block = var.vpc_cidrs[1]
  transit_gateway_id     = aws_ec2_transit_gateway.main_tgw.id
}

resource "aws_route" "vpc1_to_vpc3" {
  route_table_id         = aws_route_table.vpc1_rt.id
  destination_cidr_block = var.vpc_cidrs[2]
  transit_gateway_id     = aws_ec2_transit_gateway.main_tgw.id
}

## VPC 2 ROUTES

resource "aws_route" "vpc2_to_vpc1" {
  route_table_id         = aws_route_table.vpc2_rt.id
  destination_cidr_block = var.vpc_cidrs[0]
  transit_gateway_id     = aws_ec2_transit_gateway.main_tgw.id
}

resource "aws_route" "vpc2_to_vpc3" {
  route_table_id         = aws_route_table.vpc2_rt.id
  destination_cidr_block = var.vpc_cidrs[2]
  transit_gateway_id     = aws_ec2_transit_gateway.main_tgw.id
}

## VPC 3 ROUTES

resource "aws_route" "vpc3_to_vpc1" {
  route_table_id         = aws_route_table.vpc3_rt.id
  destination_cidr_block = var.vpc_cidrs[0]
  transit_gateway_id     = aws_ec2_transit_gateway.main_tgw.id
}

resource "aws_route" "vpc3_to_vpc2" {
  route_table_id         = aws_route_table.vpc3_rt.id
  destination_cidr_block = var.vpc_cidrs[1]
  transit_gateway_id     = aws_ec2_transit_gateway.main_tgw.id
}