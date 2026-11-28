# 04 — Configuração inicial do Terraform

## Objetivo

Nesta etapa, preparei e validei meu ambiente de trabalho antes de iniciar a implementação dos recursos na AWS.

## Ambiente de trabalho

Utilizei meu Raspberry Pi 5 como ambiente de desenvolvimento.

| Ferramenta | Configuração |
|---|---|
| Terraform | v1.17.2 |
| AWS CLI | v2.23.6 |
| Arquitetura | Linux ARM64 |
| Autenticação | Usuário IAM administrativo |
| Backend | Local |

Validei o ambiente utilizando os seguintes comandos:

```bash
terraform version
aws --version
aws sts get-caller-identity
```

Não inseri credenciais da AWS nos arquivos Terraform, pois utilizei as credenciais já configuradas no ambiente.

## Estrutura inicial

Organizei os arquivos Terraform separadamente, de acordo com suas responsabilidades.

```text
terraform/
├── .terraform/
├── .terraform.lock.hcl
├── versions.tf
├── providers.tf
├── variables.tf
└── terraform.tfvars
```

| Arquivo | Finalidade |
|---|---|
| `versions.tf` | Definir os requisitos de versão do Terraform e do provider AWS. |
| `providers.tf` | Configurar o provider AWS. |
| `variables.tf` | Declarar as variáveis de entrada. |
| `terraform.tfvars` | Atribuir os valores às variáveis. |
| `.terraform.lock.hcl` | Registrar a versão selecionada do provider e seus checksums. |

## Configuração das versões

Defini os seguintes requisitos:

- Terraform: `>= 1.6.0, < 2.0.0`
- Provider AWS: `~> 6.0`

Essa configuração permite atualizações compatíveis, evitando mudanças para versões principais não previstas.

## Variáveis de entrada

Utilizei os valores definidos no planejamento da infraestrutura.

| Variável | Valor |
|---|---|
| `aws_region` | us-east-1 |
| `vpc_cidr` | 10.0.0.0/16 |
| `public_subnet_1_cidr` | 10.0.1.0/24 |
| `public_subnet_2_cidr` | 10.0.2.0/24 |
| `instance_type` | t4g.micro |

Separei a declaração das variáveis de seus valores para facilitar futuras alterações sem modificar diretamente o código dos recursos.

## Inicialização e validação

Executei os seguintes comandos:

```bash
terraform init
terraform fmt
terraform validate
```

O Terraform foi inicializado com sucesso e a configuração passou pela validação.

```text
Success! The configuration is valid.
```

## O que aprendi

Aprendi a configurar um projeto Terraform desde o início, definir requisitos de versão, configurar o provider AWS e trabalhar com variáveis de entrada.

Também compreendi a importância de inicializar, formatar e validar o código antes de provisionar a infraestrutura.