# Consulta as zonas de disponibilidade disponíveis
data "aws_availability_zones" "available" {
  state = "available"
}