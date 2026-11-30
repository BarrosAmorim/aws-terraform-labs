# Criação da VPC
resource "aws_vpc" "main" {
  cidr_block           = var.vpc_cidr
  enable_dns_support   = true
  enable_dns_hostnames = true

  tags = {
    Name = "web-infrastructure-vpc"
  }
}

# Criação da primeira subnet pública
resource "aws_subnet" "public_1" {
  vpc_id                  = aws_vpc.main.id //Estou informando ao Terraform que a subnet depende da VPC
  cidr_block              = var.public_subnet_1_cidr
  availability_zone       = data.aws_availability_zones.available.names[0] //O índice [0] seleciona a primeira zona retornada, enquanto [1] seleciona a segunda.
  map_public_ip_on_launch = true

  tags = {
    Name = "web-infrastructure-public-subnet-01"
  }
}

# Criação da segunda subnet pública
resource "aws_subnet" "public_2" {
  vpc_id                  = aws_vpc.main.id
  cidr_block              = var.public_subnet_2_cidr
  availability_zone       = data.aws_availability_zones.available.names[1]
  map_public_ip_on_launch = true

  tags = {
    Name = "web-infrastructure-public-subnet-02"
  }
}

# Criação do Internet Gateway
resource "aws_internet_gateway" "main" {
  vpc_id = aws_vpc.main.id //O Terraform entende que precisa criar a VPC antes de criar e associar o Internet Gateway.

  tags = {
    Name = "web-infrastructure-igw"
  }
}

# Criação da tabela de rotas pública
resource "aws_route_table" "public" {
  vpc_id = aws_vpc.main.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.main.id
  }

  tags = {
    Name = "web-infrastructure-public-rt"
  }
}

# Associação da primeira subnet pública à tabela de rotas
resource "aws_route_table_association" "public_1" {
  subnet_id      = aws_subnet.public_1.id
  route_table_id = aws_route_table.public.id
}

# Associação da segunda subnet pública à tabela de rotas
resource "aws_route_table_association" "public_2" {
  subnet_id      = aws_subnet.public_2.id
  route_table_id = aws_route_table.public.id
}