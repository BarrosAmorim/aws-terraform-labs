# 06 — Implementação da segurança

## Objetivo

Nesta etapa, configurei os recursos de segurança necessários para controlar o tráfego de rede e permitir o acesso administrativo à futura instância EC2.

## Recursos e configurações

| Componente | Configuração |
|---|---|
| Provider HTTP | hashicorp/http ~> 3.0 |
| Consulta do IP público | HTTPS |
| Security Group | web-infrastructure-sg |
| SSH — porta 22 | IP público /32 |
| HTTP — porta 80 | 0.0.0.0/0 |
| Egress | Todo o tráfego IPv4 permitido |
| Algoritmo da chave SSH | ED25519 |
| AWS Key Pair | aws-web-infrastructure |

## Arquitetura de segurança

```text
           Internet
               |
      +--------+---------+
      |                  |
   SSH:22             HTTP:80
 IP público/32       0.0.0.0/0
      |                  |
+-----+------------------+-----+
|       Security Group         |
|                              |
| Ingress: SSH e HTTP          |
| Egress: todo tráfego IPv4    |
+--------------+---------------+
               |
          Futura EC2
             Nginx
```

## Consulta automática do IP público

Adicionei o provider `hashicorp/http` ao arquivo `versions.tf` e executei a inicialização do Terraform.

Configurei um Data Source no arquivo `data.tf` para consultar meu endereço IP público através do serviço `checkip.amazonaws.com`, utilizando HTTPS.

Utilizei a função `chomp()` para remover a quebra de linha da resposta e acrescentei `/32` para restringir o acesso SSH a um único endereço IPv4.

```hcl
cidr_blocks = ["${chomp(data.http.my_ip.response_body)}/32"]
```

## Security Group

Criei o Security Group no arquivo `main.tf`, associando-o à VPC configurada anteriormente.

Permiti o acesso HTTP para qualquer endereço IPv4, pois o objetivo do projeto é disponibilizar um servidor web público.

Restringi o acesso SSH ao meu IP público e liberei o tráfego de saída para permitir a instalação de pacotes, atualizações e arquivos da aplicação.

Mantive as regras dentro do próprio recurso `aws_security_group`, seguindo a abordagem do exercício original.

## Geração das chaves SSH

Antes de gerar as chaves, verifiquei o conteúdo do diretório `~/.ssh/` para evitar sobrescrever arquivos existentes.

Utilizei o algoritmo ED25519 por ser moderno, seguro e compatível com a instância Linux planejada.

```bash
ssh-keygen -t ed25519 -C "aws-web-infrastructure" -f ~/.ssh/aws-web-infrastructure
```

Os arquivos foram gerados com as seguintes permissões:

| Arquivo | Permissão |
|---|---|
| aws-web-infrastructure | 600 |
| aws-web-infrastructure.pub | 644 |

Mantive ambas as chaves fora do repositório Git.

## AWS Key Pair

Configurei o recurso `aws_key_pair` para gerenciar o registro da chave pública na AWS.

```hcl
public_key = file(pathexpand("~/.ssh/aws-web-infrastructure.pub"))
```

Utilizei `pathexpand()` para localizar o diretório pessoal do usuário e `file()` para ler o conteúdo da chave pública.

A chave privada permanece armazenada localmente no Raspberry Pi.

## Validação

Durante a implementação, utilizei os seguintes comandos:

```bash
terraform init
terraform fmt
terraform validate
terraform plan
```

Acompanhei a evolução do planejamento:

| Implementação | Recursos planejados |
|---|---:|
| Infraestrutura de rede | 7 |
| Security Group | 8 |
| AWS Key Pair | 9 |

O planejamento final apresentou o resultado esperado:

```text
Plan: 9 to add, 0 to change, 0 to destroy.
```

Também utilizei o `git status` para verificar os arquivos modificados antes do versionamento.


## O que aprendi

Aprendi a controlar o tráfego de entrada e saída utilizando Security Groups, consultar informações externas através do provider HTTP e restringir o acesso SSH dinamicamente.

Também compreendi a diferença entre chaves públicas e privadas, suas permissões e como gerenciar o registro de uma chave pública na AWS utilizando Terraform.