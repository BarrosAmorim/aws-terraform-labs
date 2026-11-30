# 05 — Implementação da rede

## Objetivo

Nesta etapa, implementei o código Terraform responsável pela infraestrutura de rede, seguindo as configurações definidas no planejamento do projeto.

## Organização do código

Decidi manter todos os recursos no arquivo `main.tf`, pois este projeto possui uma infraestrutura pequena. Utilizei o arquivo `data.tf` para separar as consultas de informações da AWS.

## Recursos configurados

| Recurso | Configuração |
|---|---|
| VPC | 10.0.0.0/16 |
| Subnet pública 01 | 10.0.1.0/24 |
| Subnet pública 02 | 10.0.2.0/24 |
| Availability Zones | Duas, consultadas automaticamente |
| Internet Gateway | 1 |
| Route Table pública | 1 |
| Route Table Associations | 2 |
| DNS Resolution e Hostnames | Habilitados |
| IPv4 público automático | Habilitado nas subnets |

## Arquitetura da rede

```text
                    Internet
                        |
                Internet Gateway
                        |
+-----------------------------------------------+
| VPC: 10.0.0.0/16                              |
|                                               |
|           Public Route Table                  |
|           0.0.0.0/0 -> IGW                    |
|                |             |                |
|           Association   Association           |
|                |             |                |
|  +-------------+--+   +------+-------------+  |
|  | Public Subnet  |   | Public Subnet      |  |
|  | 10.0.1.0/24    |   | 10.0.2.0/24        |  |
|  | us-east-1a     |   | us-east-1b         |  |
|  +----------------+   +--------------------+  |
+-----------------------------------------------+
```

## Implementação

Criei uma VPC personalizada utilizando o CIDR definido nas variáveis e habilitei os recursos de DNS.

Utilizei o Data Source `aws_availability_zones` para consultar automaticamente as zonas de disponibilidade da região, evitando definir seus nomes diretamente no código.

Configurei duas subnets em zonas diferentes, um Internet Gateway e uma tabela de rotas compartilhada, com uma rota padrão `0.0.0.0/0` direcionada ao IGW.

Por fim, associei as duas subnets à tabela de rotas pública.

## Dependências entre os recursos

Utilizei referências entre os recursos para que o Terraform identificasse automaticamente suas dependências.

```hcl
vpc_id = aws_vpc.main.id
```

Dessa forma, o Terraform entende que precisa criar a VPC antes dos recursos que dependem dela, sem a necessidade de definir manualmente a ordem de criação.

## Validação

Executei os seguintes comandos:

```bash
terraform fmt
terraform validate
terraform plan
```

A configuração foi validada com sucesso.

```text
Success! The configuration is valid.
```

O planejamento apresentou os sete recursos esperados:

```text
Plan: 7 to add, 0 to change, 0 to destroy.
```

Também confirmei a consulta automática das zonas `us-east-1a` e `us-east-1b`.

## Problema encontrado e solução

Durante a primeira execução do `terraform plan`, identifiquei que apenas cinco recursos estavam sendo apresentados.

```text
Plan: 5 to add, 0 to change, 0 to destroy.
```

Verifiquei que não havia salvado as últimas alterações do `main.tf`, deixando as duas associações da tabela de rotas fora do planejamento.

Após salvar o arquivo e executar novamente o comando, os sete recursos foram apresentados corretamente.

Aprendi que uma configuração válida não significa necessariamente que ela esteja completa. Por isso, é importante comparar o resultado do planejamento com a arquitetura definida.

## Custos e decisões técnicas

Os recursos de rede configurados não possuem cobrança direta por hora.

Mantive uma única tabela de rotas compartilhada e não utilizei NAT Gateway, pois não existem subnets privadas neste projeto.

O uso futuro de IPv4 público e a transferência de dados poderão gerar cobranças.

Nenhum recurso foi provisionado nesta etapa.

**Custo acumulado: US$ 0,00.**

## O que aprendi

Aprendi a configurar uma rede personalizada na AWS utilizando Terraform, compreender a função dos CIDRs, consultar informações através de Data Sources e trabalhar com dependências implícitas.

Também compreendi a relação entre Internet Gateway, Route Table e Route Table Association, além da importância de revisar o `terraform plan` antes de provisionar a infraestrutura.