## Visão geral

Neste projeto, implementei uma infraestrutura web na AWS utilizando
Terraform e os princípios de Infrastructure as Code (IaC).

O objetivo foi desenvolver conhecimentos práticos em redes, segurança,
computação, armazenamento e automação de infraestrutura na AWS.

A aplicação utilizada foi o WebGL Globe, disponibilizada através
de um servidor web Nginx em uma instância EC2.

## Arquitetura

```text
                              Internet
                                  |
                                  |
+-------------------------------------------------------------------+
| AWS Region: us-east-1                                             |
|                                                                   |
|  +-------------------------------------------------------------+  |
|  | VPC: 10.0.0.0/16                                            |  |
|  |                                                             |  |
|  |                  +-----------------------+                  |  |
|  |                  |   Internet Gateway    |                  |  |
|  |                  +-----------+-----------+                  |  |
|  |                              |                              |  |
|  |                  +-----------+-----------+                  |  |
|  |                  |  Public Route Table   |                  |  |
|  |                  |    0.0.0.0/0 -> IGW   |                  |  |
|  |                  +-----------+-----------+                  |  |
|  |                              |                              |  |
|  |              +---------------+---------------+              |  |
|  |              |                               |              |  |
|  |  +-----------+-----------+       +-----------+-----------+  |  |
|  |  | AZ: us-east-1a        |       | AZ: us-east-1b        |  |  |
|  |  |                       |       |                       |  |  |
|  |  | Public Subnet 01      |       | Public Subnet 02      |  |  |
|  |  | 10.0.1.0/24           |       | 10.0.2.0/24           |  |  |
|  |  |                       |       |                       |  |  |
|  |  | +-------------------+ |       |                       |  |  |
|  |  | | Security Group    | |       |                       |  |  |
|  |  | | HTTP 80: Public   | |       |                       |  |  |
|  |  | | SSH 22: My IP     | |       |                       |  |  |
|  |  | |                   | |       |                       |  |  |
|  |  | | +---------------+ | |       |     No instances      |  |  |
|  |  | | | EC2 t4g.micro | | |       |                       |  |  |
|  |  | | | Public IPv4   | | |       |                       |  |  |
|  |  | | | AL2023 ARM64  | | |       |                       |  |  |
|  |  | | | Nginx         | | |       |                       |  |  |
|  |  | | | WebGL Globe   | | |       |                       |  |  |
|  |  | | +-------+-------+ | |       |                       |  |  |
|  |  | +---------|---------+ |       |                       |  |  |
|  |  |           |           |       |                       |  |  |
|  |  | +---------+---------+ |       |                       |  |  |
|  |  | | EBS gp3 - 8 GiB   | |       |                       |  |  |
|  |  | | Encrypted         | |       |                       |  |  |
|  |  | +-------------------+ |       |                       |  |  |
|  |  +-----------------------+       +-----------------------+  |  |
|  |                                                             |  |
|  +-------------------------------------------------------------+  |
|                                                                   |
+-------------------------------------------------------------------+

                 Infrastructure as Code - Terraform
```

## Tecnologias utilizadas

- Amazon Web Services (AWS)
- Terraform
- AWS CLI
- Amazon Linux 2023 (ARM64)
- Nginx
- Bash
- Git e GitHub

## Recursos provisionados

| Recurso | Configuração |
| --- | --- |
| Região | us-east-1 |
| VPC | 10.0.0.0/16 |
| Subnet pública 01 | 10.0.1.0/24 |
| Subnet pública 02 | 10.0.2.0/24 |
| Zonas de disponibilidade | 2 |
| Internet Gateway | 1 |
| Route Table | 1 |
| Route Table Associations | 2 |
| Security Group | 1 |
| Key Pair | 1 |
| EC2 | t4g.micro |
| vCPUs | 2 |
| Memória RAM | 1 GiB |
| AMI | Amazon Linux 2023 ARM64 |
| EBS | gp3, 8 GiB, criptografado |
| Servidor web | Nginx |
| Aplicação | WebGL Globe |

## Segurança

- Acesso SSH restrito ao IP público da minha conexão (/32).
- Acesso HTTP público pela porta 80.
- Autenticação SSH por chave ED25519.
- Volume EBS criptografado.
- Arquivos de estado e variáveis locais protegidos pelo `.gitignore`.

## Otimização de custos

Durante o planejamento, priorizei recursos de baixo custo,
mantendo os objetivos de aprendizagem do projeto.

- Instância EC2 baseada em AWS Graviton.
- Amazon Linux sem custo adicional de licença.
- Créditos de CPU no modo Standard.
- Volume gp3 de 8 GiB.
- Monitoramento detalhado desabilitado.
- Sem NAT Gateway, Elastic IP ou Load Balancer.
- Exclusão automática do EBS no encerramento da EC2.
- Destruição da infraestrutura após a conclusão dos testes.

## Como reproduzir

### Pré-requisitos

- Terraform >= 1.6 e < 2.0.
- AWS CLI configurada.
- Conta AWS com permissões para provisionar os recursos.
- Git e cliente SSH.

### Configuração

Acesse o diretório Terraform:

```bash
cd terraform
```

Crie uma chave SSH, caso ainda não exista:

```bash
ssh-keygen -t ed25519 -f ~/.ssh/aws-web-infrastructure
```

Crie o arquivo de variáveis locais:

```bash
cp terraform.tfvars.example terraform.tfvars
```

Inicialize e valide o Terraform:

```bash
terraform init
terraform fmt -check -recursive
terraform validate
terraform plan
```

### Provisionamento

Revise o plano antes de provisionar a infraestrutura.

```bash
terraform apply
terraform output
```

Após o provisionamento, aguarde a conclusão do script de
inicialização da EC2 e utilize o endereço apresentado
no output `website_url` para acessar a aplicação.

### Encerramento

Após concluir os testes, remova a infraestrutura:

```bash
terraform destroy
terraform state list
```

A infraestrutura pode gerar cobranças enquanto estiver provisionada,
incluindo EC2, EBS e endereço IPv4 público.

## Documentação

Documentei cada etapa do projeto, desde a análise inicial
até a validação e o encerramento da infraestrutura.

| Etapa | Descrição |
| --- | --- |
| 01 | [Análise do exercício](docs/steps/01-analise-do-exercicio.md) |
| 02 | [Entendendo o problema](docs/steps/02-entendendo-o-problema.md) |
| 03 | [Planejamento da infraestrutura](docs/steps/03-planejamento-da-infraestrutura.md) |
| 04 | [Configuração inicial do Terraform](docs/steps/04-configuracao-inicial-do-terraform.md) |
| 05 | [Implementação da rede](docs/steps/05-implementacao-da-rede.md) |
| 06 | [Implementação da segurança](docs/steps/06-implementacao-da-seguranca.md) |
| 07 | [Implementação da EC2](docs/steps/07-implementacao-da-ec2.md) |
| 08 | [Provisionamento da infraestrutura](docs/steps/08-provisionamento-da-infraestrutura.md) |
| 09 | [Validação e testes da infraestrutura](docs/steps/09-validacao-e-testes-da-infraestrutura.md) |
| 10 | Documentação final e encerramento |

## Evidências

### Mapa de recursos da VPC

![VPC Resource Map](docs/evidence/01-vpc-resource-map.png)

### Instância EC2

![EC2 Instance](docs/evidence/04-ec2-instance.png)

### Demais evidências

- [Public Route Table](docs/evidence/02-public-route-table.png)
- [Security Group](docs/evidence/03-security-group.png)
- [EBS Volume](docs/evidence/05-ebs-volume.png)
- [EBS Monitoring](docs/evidence/06-ebs-monitoring.png)

## Aprendizados

Durante o desenvolvimento deste projeto, pratiquei:

- Planejamento de infraestrutura na AWS.
- Configuração de redes, subnets e roteamento.
- Controle de acesso utilizando Security Groups.
- Provisionamento de instâncias EC2 com Terraform.
- Utilização de variáveis, outputs e data sources.
- Gerenciamento de dependências entre recursos.
- Automação de servidores utilizando User Data.
- Gerenciamento do ciclo de vida da infraestrutura.
- Segurança e otimização de custos.
- Documentação técnica e versionamento com Git.

## Limitações

Este projeto possui finalidade educacional e não representa
uma arquitetura de produção.

Apesar de utilizar duas zonas de disponibilidade, a aplicação
não possui alta disponibilidade, pois utiliza apenas uma EC2.

A infraestrutura utiliza HTTP, subnets públicas e Terraform State local.

## Status do projeto

Concluído.

A infraestrutura foi provisionada, validada e destruída.

Após o encerramento, verifiquei o Terraform State e consultei
os recursos na região us-east-1, confirmando a ausência de
instâncias EC2, volumes EBS, Elastic IPs, NAT Gateways
e da VPC utilizada neste projeto.

O código, a documentação e as evidências foram preservados
para reprodução do laboratório e apresentação no portfólio.
EOF