cat > docs/steps/08-provisionamento-da-infraestrutura.md <<'EOF'
# 08 — Provisionamento da infraestrutura

## Objetivo

Nesta etapa, provisionei a infraestrutura na AWS utilizando o Terraform, seguindo as configurações de rede, segurança e EC2 implementadas anteriormente.

## Verificação do ambiente

Antes do provisionamento, verifiquei o diretório do projeto, o estado do repositório Git e a autenticação na AWS.

```bash
pwd
git status
ls -lah
aws sts get-caller-identity
```

Confirmei que o ambiente estava preparado e que as credenciais da AWS estavam funcionando.

## Formatação e validação

Executei os seguintes comandos para verificar a formatação e a consistência das configurações:

```bash
terraform fmt -check -recursive -diff
terraform validate
```

As verificações foram concluídas sem erros e nenhuma alteração no código foi necessária.

## Plano de execução

Gerei e salvei o plano de execução antes de provisionar a infraestrutura:

```bash
terraform plan -out=tfplan
```

Resultado:

```text
Plan: 10 to add, 0 to change, 0 to destroy.
```

Analisei os recursos, as configurações da EC2, as regras do Security Group e os custos estimados antes de executar o plano.

## Recursos provisionados

| Recurso | Quantidade |
|---|---:|
| VPC | 1 |
| Public Subnet | 2 |
| Internet Gateway | 1 |
| Route Table | 1 |
| Route Table Association | 2 |
| Security Group | 1 |
| Key Pair | 1 |
| EC2 | 1 |
| **Total** | **10** |

## Provisionamento

Executei o plano previamente analisado:

```bash
terraform apply tfplan
```

Resultado:

```text
Apply complete! Resources: 10 added, 0 changed, 0 destroyed.
```

Os seis Outputs configurados foram retornados corretamente.

## Conferência dos recursos

Utilizei o comando `terraform state list` para verificar os recursos registrados no estado do Terraform.

Identifiquei dez recursos gerenciados e três Data Sources.

Também consultei a instância diretamente pela AWS CLI e confirmei as seguintes configurações:

| Configuração | Resultado |
|---|---|
| Estado | running |
| Tipo de instância | t4g.micro |
| Arquitetura | arm64 |
| Zona de disponibilidade | us-east-1a |
| IMDSv2 | required |
| IPv4 público | Atribuído |

Confirmei que o IMDSv2 estava sendo exigido pela instância, mesmo sem configurar explicitamente essa opção no Terraform.

## Proteção dos arquivos locais

Verifiquei se os arquivos de plano e estado estavam protegidos pelo `.gitignore`.

```bash
git check-ignore -v tfplan
git check-ignore -v terraform.tfstate
git status --short
```

Confirmei que esses arquivos estavam sendo ignorados pelo Git.

## Destruição temporária

Como os testes seriam realizados em outra sessão, destruí a infraestrutura para evitar custos desnecessários.

```bash
terraform plan -destroy -out=tfplan-destroy
terraform apply tfplan-destroy
```

Resultado:

```text
Apply complete! Resources: 0 added, 0 changed, 10 destroyed.
```

Consultei a AWS CLI e confirmei a ausência de instâncias EC2, volumes EBS, Elastic IPs e NAT Gateways na região utilizada.

Identifiquei uma VPC de um laboratório anterior, sem interfaces de rede associadas, e optei por preservá-la.

Verifiquei o estado final e removi os arquivos temporários:

```bash
terraform state list
rm -f tfplan tfplan-destroy
git status --short
```

## Conclusão

Provisionei e conferi os dez recursos com sucesso, sem necessidade de alterar o código Terraform.

Também destruí a infraestrutura temporariamente para evitar cobranças durante o intervalo entre as atividades.

Na próxima etapa, realizarei um novo provisionamento para validar o acesso SSH, a execução do User Data, o funcionamento do Nginx e a disponibilidade da aplicação WebGL Globe.
EOF