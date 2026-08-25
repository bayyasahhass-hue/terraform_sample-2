resource "aws_vpc" "vpc-1" {
  cidr_block = "13.0.0.0/16"

  tags = {
    name = "myvpc-1"
  }
}


resource "aws_subnet" "public" {
  availability_zone       = "us-east-1a"
  vpc_id                  = aws_vpc.vpc-1.id
  cidr_block              = "13.0.1.0/24"
  map_public_ip_on_launch = "true"

  tags = {
    name = "test-public-1"
  }
}

resource "aws_route_table" "pub-rt" {
  vpc_id = aws_vpc.vpc-1.id

  tags = {
    name = "pub_1"
  }
}

resource "aws_internet_gateway" "igw" {
  vpc_id = aws_vpc.vpc-1.id

  tags = {
    name = "igw-p"
  }
}

resource "aws_route" "rout-pub" {
  route_table_id         = aws_route_table.pub-rt.id
  destination_cidr_block = "0.0.0.0/0"
  gateway_id             = aws_internet_gateway.igw.id
}