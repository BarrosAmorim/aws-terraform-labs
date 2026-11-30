# Consulta as zonas de disponibilidade disponíveis
data "aws_availability_zones" "available" {
  state = "available"
}

# Consulta o endereço IP público da conexão
data "http" "my_ip" {
  url = "https://checkip.amazonaws.com"
}