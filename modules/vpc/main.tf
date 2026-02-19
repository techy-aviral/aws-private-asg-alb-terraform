# Virtual Private Cloud
resource "aws_vpc" "my_vpc"{
    cidr_block = "10.0.0.0/16"
    tags = {
      Name= "website-vpc"
    }
}

# Public Subnet 1
resource "aws_subnet" "my_public_subnet" {
  vpc_id     = aws_vpc.my_vpc.id
  cidr_block = "10.0.0.0/24"
  map_public_ip_on_launch= true
  availability_zone = "us-east-1a"

  tags = {
    Name = "my-public-subnet"
  }
}

# Public Subnet 2
resource "aws_subnet" "my_public_subnet2" {
  vpc_id     = aws_vpc.my_vpc.id
  cidr_block = "10.0.1.0/24"
  availability_zone = "us-east-1b"
  map_public_ip_on_launch= true

  tags = {
    Name = "my-public-subnet"
  }
}

# Private Subnet 
resource "aws_subnet" "my_private_subnet" {
  vpc_id = aws_vpc.my_vpc.id
  cidr_block = "10.0.2.0/24"
  availability_zone = "us-east-1a"
  tags = {
    Name = "my-private-subnet"
  }
}

# Internet Gateway Attached to VPC
resource "aws_internet_gateway" "my_igw" {
  vpc_id = aws_vpc.my_vpc.id

  tags = {
    Name = "my-igw"
  }
}

# Elastic IP
resource "aws_eip" "my-eip" {
  domain = "vpc"
}

# NAT Gateway attached VPC
resource "aws_nat_gateway" "my_natgw" {
  vpc_id            = aws_vpc.my_vpc.id
  availability_mode = "regional"

  tags = {
    Name = "my-natgw"
  }
  depends_on = [aws_internet_gateway.my_igw]
}

# Public Route Table
resource "aws_route_table" "public_subnet_rt" {
  vpc_id = aws_vpc.my_vpc.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.my_igw.id
  }

  tags = {
    Name = "public-subnet-rt"
  }
}

# Private Route Table
resource "aws_route_table" "private_subnet_rt" {
  vpc_id = aws_vpc.my_vpc.id

  route {
    cidr_block = "0.0.0.0/0"
    nat_gateway_id = aws_nat_gateway.my_natgw.id

  }

  tags = {
    Name = "private-subnet-rt"
  }
}

# public route table association to public subnet 1
resource "aws_route_table_association" "associate_rt_to_pub_sub" {
  subnet_id      = aws_subnet.my_public_subnet.id
  route_table_id = aws_route_table.public_subnet_rt.id
}

# public route table association to public subnet 2
resource "aws_route_table_association" "associate_rt_to_pub_sub2" {
  subnet_id      = aws_subnet.my_public_subnet2.id
  route_table_id = aws_route_table.public_subnet_rt.id
}


# private route table association to private subnet
resource "aws_route_table_association" "associate_rt_to_priv_sub" {
  subnet_id      = aws_subnet.my_private_subnet.id
  route_table_id = aws_route_table.private_subnet_rt.id
}


# Output for consumption for other modules
output "vpc_id" {
  value = aws_vpc.my_vpc.id
}

output "my_private_subnet" {
  value = aws_subnet.my_private_subnet.id
}

output "my_public_subnet" {
  value = aws_subnet.my_public_subnet.id
}


output "my_public_subnet2" {
  value = aws_subnet.my_public_subnet2.id
  
}
