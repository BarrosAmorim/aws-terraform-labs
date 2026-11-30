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

# Criação do Security Group do servidor web
resource "aws_security_group" "webserver" {
  name        = "web-infrastructure-sg"
  description = "Controla o trafego de rede do servidor web"
  vpc_id      = aws_vpc.main.id

  # Permite acesso SSH somente pelo IP público consultado
  ingress {
    description = "Acesso SSH restrito ao IP publico"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["${chomp(data.http.my_ip.response_body)}/32"]
  }

  # Permite acesso público ao servidor web
  ingress {
    description = "Acesso HTTP publico"
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  # Permite todo o tráfego de saída IPv4
  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "web-infrastructure-sg"
  }
}

# Registro da chave pública SSH na AWS
resource "aws_key_pair" "webserver" {
  key_name   = "aws-web-infrastructure"
  public_key = file(pathexpand("~/.ssh/aws-web-infrastructure.pub"))

  tags = {
    Name = "web-infrastructure-key"
  }
}

# Criação da instância EC2 do servidor web
resource "aws_instance" "webserver" {
  ami                         = data.aws_ami.amazon_linux.id
  instance_type               = var.instance_type
  subnet_id                   = aws_subnet.public_1.id
  vpc_security_group_ids      = [aws_security_group.webserver.id]
  key_name                    = aws_key_pair.webserver.key_name
  associate_public_ip_address = true
  monitoring                  = false

  # Script de configuração inicial da instância
  user_data                   = file("${path.module}/scripts/user-data.sh")
  user_data_replace_on_change = true

  # Configuração dos créditos de CPU
  credit_specification {
    cpu_credits = "standard"
  }

  # Configuração do volume raiz da instância
  root_block_device {
    volume_type           = "gp3"
    volume_size           = 8
    encrypted             = true
    delete_on_termination = true

    tags = {
      Name = "web-infrastructure-ebs"
    }
  }

  # Garante que a rota pública esteja associada antes da criação da EC2
  depends_on = [
    aws_route_table_association.public_1
  ]

  tags = {
    Name = "web-infrastructure-ec2"
  }
}
