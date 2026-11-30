# 07 — Implementação da EC2

## Objetivo

Nesta etapa, implementei a instância EC2 responsável por executar o Nginx e disponibilizar a aplicação WebGL Globe, utilizando a infraestrutura de rede e segurança configurada anteriormente.

## Configurações da instância

| Configuração | Valor |
|---|---|
| Região | us-east-1 |
| Tipo de instância | t4g.micro |
| Arquitetura | ARM64 |
| Processador | AWS Graviton2 |
| vCPUs | 2 |
| Memória RAM | 1 GiB |
| Sistema operacional | Amazon Linux 2023 |
| Subnet | Public Subnet 01 |
| Armazenamento | EBS gp3 — 8 GiB |
| Criptografia | Habilitada |
| IPv4 público | Habilitado |
| Créditos de CPU | Standard |
| Monitoramento | Básico |

Escolhi essas configurações para atender aos requisitos do exercício, mantendo o menor custo possível.

## Consulta automática da AMI

Utilizei o Data Source `aws_ami` no arquivo `data.tf` para localizar automaticamente uma imagem oficial do Amazon Linux 2023 compatível com ARM64.

Dessa forma, evitei utilizar identificadores fixos de AMIs.

## Implementação da EC2

Configurei o recurso `aws_instance` no arquivo `main.tf`, associando a subnet pública, o Security Group e o Key Pair criados nas etapas anteriores.

Também configurei o volume EBS com criptografia e exclusão automática ao terminar a instância, evitando armazenamento residual e cobranças desnecessárias.

## Automação com User Data

Criei o arquivo `scripts/user-data.sh` para automatizar a configuração inicial do servidor.

O script foi configurado para:

- Instalar o Nginx e o Git.
- Clonar o repositório WebGL Globe.
- Copiar os arquivos da aplicação para o diretório do Nginx.
- Remover os arquivos temporários.
- Habilitar e iniciar o Nginx.

Utilizei `depends_on` para garantir que a associação da tabela de rotas pública seja concluída antes da criação da EC2.

## Outputs

Criei o arquivo `outputs.tf` para facilitar a identificação dos recursos e os testes posteriores.

| Output | Finalidade |
|---|---|
| `vpc_id` | Identificar a VPC |
| `instance_id` | Identificar a EC2 |
| `ami_id` | Identificar a AMI |
| `public_ip` | Consultar o IPv4 público |
| `website_url` | Acessar a aplicação |
| `ssh_command` | Facilitar o acesso SSH |

## Validação

Executei os seguintes comandos para verificar a configuração:

```bash
terraform fmt -check -recursive
bash -n scripts/user-data.sh
terraform validate
terraform plan
git status --short
git diff --check
```

Resultado final do planejamento:

```text
Plan: 10 to add, 0 to change, 0 to destroy.
```

O Terraform reconheceu os dez recursos e os seis Outputs configurados.

## Troubleshooting

### Erro no bloco root_block_device

Durante a configuração do EBS, encontrei o seguinte erro:

```text
Unexpected block: Blocks of type "root_block_device" are not expected here
```

Revisei a estrutura do recurso `aws_instance`, reposicionei o bloco de armazenamento e executei novamente a validação. O planejamento foi concluído sem erros.

### Linha em branco no final do arquivo

O comando `git diff --check` identificou uma linha em branco excedente no final do `main.tf`.

Removi a linha adicional e executei novamente o comando, que não apresentou novos problemas.

## Limitações

- Apenas uma instância EC2, sem alta disponibilidade.
- Acesso web por HTTP, sem HTTPS.
- Dependência do GitHub durante a instalação da aplicação.
- A atualização da AMI ou do User Data pode provocar a substituição da instância.

## Conclusão

Concluí a implementação da EC2, do armazenamento EBS, do User Data e dos Outputs. Validei a configuração e corrigi os problemas encontrados durante o desenvolvimento.

A infraestrutura está pronta para o provisionamento, mas o funcionamento da instância e da aplicação ainda precisa ser testado na AWS.