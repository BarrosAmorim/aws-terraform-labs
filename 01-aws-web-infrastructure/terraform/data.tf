# Consulta as zonas de disponibilidade disponíveis
data "aws_availability_zones" "available" {
  state = "available"
}

# Consulta o endereço IP público da conexão
data "http" "my_ip" {
  url = "https://checkip.amazonaws.com"
}

# Consulta a AMI oficial mais recente do Amazon Linux 2023 ARM64
data "aws_ami" "amazon_linux" {
  most_recent = true
  owners      = ["amazon"]

  filter {
    name   = "name"
    values = ["al2023-ami-2023.*-kernel-*-arm64"]
  }

  filter {
    name   = "architecture"
    values = ["arm64"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }

  filter {
    name   = "root-device-type"
    values = ["ebs"]
  }
}