# 03 — Planejamento da infraestrutura

## Objetivo

Antes de iniciar a implementação com Terraform, defini os recursos necessários para construir uma infraestrutura web funcional, organizada, segura para os testes e com baixo custo.

## Configuração da rede

| Recurso | Configuração |
|---|---|
| Região | us-east-1 |
| VPC | 10.0.0.0/16 |
| Subnet pública 01 | 10.0.1.0/24 |
| Subnet pública 02 | 10.0.2.0/24 |
| Availability Zones | Duas |
| Internet Gateway | 1 |
| Route Table | 1 |
| Route Table Associations | 2 |
| DNS Resolution e Hostnames | Habilitados |

Decidi criar uma VPC própria com duas subnets públicas em zonas de disponibilidade diferentes, compartilhando uma Route Table com acesso à internet através do Internet Gateway.

Não utilizarei NAT Gateway, pois não teremos subnets privadas neste projeto.

## Segurança

| Direção | Porta | Origem/Destino |
|---|---|---|
| Entrada | 22 (SSH) | Meu IP público /32 |
| Entrada | 80 (HTTP) | 0.0.0.0/0 |
| Saída | Todas | 0.0.0.0/0 |

O acesso SSH será restrito ao meu IP público, consultado automaticamente através de HTTPS.

Utilizarei um Key Pair ED25519 gerado localmente. Apenas a chave pública será registrada na AWS.

## Configuração da EC2

| Recurso | Configuração |
|---|---|
| Tipo de instância | t4g.micro |
| Arquitetura | ARM64 |
| vCPUs | 2 |
| Memória RAM | 1 GiB |
| Sistema operacional | Amazon Linux 2023 |
| Modelo de cobrança | On-Demand |
| Créditos de CPU | Standard |
| Monitoramento | Básico |
| IPv4 público | Habilitado |
| Volume EBS | gp3 — 8 GiB (previsto) |
| Criptografia EBS | Habilitada — aws/ebs |
| Exclusão automática do EBS | Habilitada |
| Servidor web | Nginx |
| Instalação | User Data |

Escolhi a `t4g.micro` por apresentar um bom equilíbrio entre desempenho e custo.

A instalação do Nginx será automatizada através de um script separado dos arquivos Terraform.

A região, os CIDRs e o tipo de instância serão configurados através de variáveis. A AMI oficial e as zonas de disponibilidade serão consultadas automaticamente utilizando Data Sources.

## Arquitetura planejada

```text
                    Internet
                        |
                Internet Gateway
                        |
+-----------------------------------------------+
| VPC: 10.0.0.0/16                              |
|                                               |
|          Public Route Table                   |
|          0.0.0.0/0 -> IGW                     |
|               |             |                 |
|  +------------+---+   +-----+--------------+  |
|  | AZ 01          |   | AZ 02              |  |
|  | Public Subnet  |   | Public Subnet      |  |
|  | 10.0.1.0/24    |   | 10.0.2.0/24        |  |
|  |                |   |                    |  |
|  | Security Group |   | Sem instancias     |  |
|  | SSH: Meu IP    |   |                    |  |
|  | HTTP: Publico  |   |                    |  |
|  |       |        |   |                    |  |
|  | EC2 t4g.micro  |   |                    |  |
|  | Nginx          |   |                    |  |
|  +----------------+   +--------------------+  |
+-----------------------------------------------+
```

## Limitações

Por se tratar de um laboratório, não utilizarei NAT Gateway, Load Balancer, Auto Scaling ou HTTPS. Apesar das duas zonas de disponibilidade, a aplicação não terá alta disponibilidade, pois contará com apenas uma EC2.

## O que aprendi

Aprendi que planejar uma infraestrutura envolve avaliar custos, segurança, desempenho e a necessidade de cada recurso antes de provisioná-lo.

Com esse planejamento, posso iniciar a implementação utilizando Terraform com uma visão clara do que pretendo construir.