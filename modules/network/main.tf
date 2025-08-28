# Public Route Table
resource "aws_route_table" "public" {
  vpc_id = var.vpc_id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = var.internet_gateway_id
  }

  tags = {
    Name = "public-route-table"
  }
}

resource "aws_route_table_association" "public" {
  count          = length(var.public_subnet_ids)
  subnet_id      = element(var.public_subnet_ids, count.index)
  route_table_id = aws_route_table.public.id
}

# Private Route Tables (one per AZ)
resource "aws_route_table" "private" {
  count  = length(var.availability_zones)
  vpc_id = var.vpc_id

  route {
    cidr_block     = "0.0.0.0/0"
    nat_gateway_id = element(var.nat_gateway_ids, count.index)
  }

  tags = {
    Name = "private-route-table-${element(var.availability_zones, count.index)}"
  }
}

resource "aws_route_table_association" "private" {
  count = length(var.private_subnet_ids)
  subnet_id = element(var.private_subnet_ids, count.index)
  # Associate each private subnet with the route table in its AZ
  route_table_id = element(aws_route_table.private.*.id, count.index % length(var.availability_zones))
}
