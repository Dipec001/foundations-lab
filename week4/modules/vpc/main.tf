resource "aws_vpc" "main" {
  cidr_block       = var.cidr_block

  tags = {
    Name = "main"
    Terraform = true
  }
}

resource "aws_subnet" "public" {
  count = length(var.sub_az)
  vpc_id     = aws_vpc.main.id
  cidr_block = cidrsubnet(var.cidr_block, 8, count.index)
  map_public_ip_on_launch = true
  availability_zone = var.sub_az[count.index]

  tags = {
    Name = "public-subnet-${count.index}"
    Terraform = true
  }
}

resource "aws_subnet" "private" {
  count = length(var.sub_az)
  vpc_id     = aws_vpc.main.id
  cidr_block = cidrsubnet(var.cidr_block, 8, count.index + length(var.sub_az))
  map_public_ip_on_launch = false
  availability_zone = var.sub_az[count.index]

  tags = {
    Name = "private-subnet-${count.index}"
    Terraform = true
  }
}


resource "aws_internet_gateway" "gw" {
  vpc_id = aws_vpc.main.id

  tags = {
    Name = "main"
    Terraform = true
  }
}


resource "aws_route_table" "route_to_intgw" {
  vpc_id = aws_vpc.main.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.gw.id
  }

  tags = {
    Name = "main"
    Terraform = true
  }
}


resource "aws_route_table_association" "sub_to_pub" {
  count = length(var.sub_az)
  subnet_id      = aws_subnet.public[count.index].id
  route_table_id = aws_route_table.route_to_intgw.id
}


resource "aws_security_group" "api" {
  name        = "allow_api"
  description = "Allow API inbound traffic and all outbound traffic"
  vpc_id      = aws_vpc.main.id

  tags = {
    Name = "allow_api"
  }
}

resource "aws_vpc_security_group_ingress_rule" "allow_tls_ipv4" {
  security_group_id = aws_security_group.api.id
  cidr_ipv4         = "0.0.0.0/0"
  from_port         = 443
  ip_protocol       = "tcp"
  to_port           = 443
}

resource "aws_vpc_security_group_egress_rule" "allow_all_traffic_ipv4" {
  security_group_id = aws_security_group.api.id
  cidr_ipv4         = "0.0.0.0/0"
  ip_protocol       = "-1" # semantically equivalent to all ports
}



resource "aws_security_group" "rds_sg" {
  name        = "rds_sg"
  description = "Allow API inbound traffic"
  vpc_id      = aws_vpc.main.id

  tags = {
    Name = "rds_sg"
  }
}

resource "aws_vpc_security_group_ingress_rule" "allow_api_connect" {
  security_group_id = aws_security_group.rds_sg.id
  referenced_security_group_id = aws_security_group.api.id
  from_port         = 5432
  ip_protocol       = "tcp"
  to_port           = 5432
}


resource "aws_db_subnet_group" "default" {
  name       = "main"
  subnet_ids = aws_subnet.private[*].id

  tags = {
    Name = "My DB subnet group"
  }
}
