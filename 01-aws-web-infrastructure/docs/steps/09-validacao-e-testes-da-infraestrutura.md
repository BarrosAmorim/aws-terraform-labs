# 09 — Validação e testes da infraestrutura

## Objetivo

Nesta etapa, reprovisionei a infraestrutura para validar as configurações de rede, segurança, computação e armazenamento, utilizando o Terraform, o Console da AWS e a AWS CLI.

## Validação inicial

Antes do provisionamento, verifiquei o estado do repositório e a consistência das configurações do Terraform.

```bash
git status
terraform fmt -check -recursive
terraform validate
terraform state list
```

Confirmei que o código estava válido e que não existiam recursos registrados no estado do Terraform.

## Troubleshooting

Durante o planejamento, encontrei um erro de timeout na consulta do endereço IP público.

```text
net/http: TLS handshake timeout
```

O erro ocorreu no Data Source `data.http.my_ip`, que utilizava o endpoint `checkip.amazonaws.com`.

Realizei testes de conectividade utilizando o curl:

```bash
curl -4 -v --connect-timeout 10 --max-time 20 https://checkip.amazonaws.com
curl -4 --connect-timeout 10 --max-time 15 https://api.ipify.org
curl -4 --connect-timeout 10 --max-time 15 https://ifconfig.me/ip
```

Os dois endpoints alternativos retornaram corretamente o mesmo endereço IP público.

Substituí o endpoint no arquivo `data.tf`:

```hcl
data "http" "my_ip" {
  url = "https://api.ipify.org"
}
```

Mantive a descoberta automática do IP público e a restrição do acesso SSH com máscara `/32`.

## Reprovisionamento

Validei novamente o código e gerei um novo plano de execução.

```bash
terraform validate
terraform plan -out=tfplan
terraform apply tfplan
```

O planejamento apresentou dez recursos para criação, sem alterações ou destruições.

## Validação da rede

Conferi a VPC, as duas sub-redes públicas, o Internet Gateway e a tabela de rotas pelo Console da AWS.

![Mapa de recursos da VPC](../evidence/01-vpc-resource-map.png)

Verifiquei a rota pública `0.0.0.0/0` direcionada ao Internet Gateway.

![Tabela de rotas públicas](../evidence/02-public-route-table.png)

## Validação da segurança

Conferi as regras do Security Group:

| Direção | Protocolo | Porta | Origem/Destino |
|---|---|---|---|
| Entrada | TCP | 22 | IP público /32 |
| Entrada | TCP | 80 | 0.0.0.0/0 |
| Saída | Todos | Todas | 0.0.0.0/0 |

![Regras do Security Group](../evidence/03-security-group.png)

## Validação da EC2

Conferi as configurações da instância pelo Console da AWS.

| Configuração | Resultado |
|---|---|
| Estado | Running |
| Tipo de instância | t4g.micro |
| Zona de disponibilidade | us-east-1a |
| IPv4 público | Atribuído |
| Elastic IP | Não utilizado |
| Status Checks | 3/3 aprovados |

![Detalhes da instância EC2](../evidence/04-ec2-instance.png)

## Validação do armazenamento

Conferi as configurações do volume EBS associado à instância.

| Configuração | Resultado |
|---|---|
| Capacidade | 8 GiB |
| Tipo | gp3 |
| IOPS | 3000 |
| Throughput | 125 MiB/s |
| Criptografia | Habilitada |
| Estado | In-use |
| Status | Okay |

![Detalhes do volume EBS](../evidence/05-ebs-volume.png)

Também consultei as métricas de monitoramento do volume, incluindo latência, IOPS, throughput e operações de leitura e escrita.

![Monitoramento do volume EBS](../evidence/06-ebs-monitoring.png)

## Verificação do SSH

Iniciei uma conexão SSH e comparei a fingerprint ED25519 apresentada pelo cliente com a registrada no console da instância, consultado pela AWS CLI.

Confirmei que as fingerprints eram idênticas, validando a identidade do servidor.

A autenticação SSH e os testes internos da instância não foram concluídos nesta execução.

## Destruição da infraestrutura

Após coletar as evidências, destruí a infraestrutura para evitar custos desnecessários.

```bash
terraform destroy
```

Resultado:

```text
Destroy complete! Resources: 10 destroyed.
```

Utilizei a AWS CLI para verificar os recursos remanescentes na região `us-east-1`.

| Recurso verificado | Quantidade restante |
|---|---:|
| Instâncias EC2 não terminadas | 0 |
| Volumes EBS | 0 |
| Elastic IPs | 0 |
| NAT Gateways | 0 |
| VPCs não padrão | 0 |
| Interfaces de rede | 0 |

Também confirmei que o estado do Terraform estava vazio e removi o plano de execução utilizado.

```bash
terraform state list
rm -f tfplan
git diff --check
git status --short
```

## Limitações

Priorizei a validação da infraestrutura e a coleta de evidências pelo Console da AWS.

Os testes de autenticação SSH, Cloud-init, Nginx, acesso HTTP, aplicação WebGL Globe, IMDSv2 e idempotência do Terraform não foram concluídos neste provisionamento.

## Conclusão

Validei as configurações de rede, segurança, computação e armazenamento da infraestrutura.

Identifiquei e corrigi um problema na consulta automática do IP público, mantendo as configurações originais de segurança.

Após coletar as evidências, destruí os dez recursos e confirmei a ausência de recursos remanescentes nas categorias verificadas, evitando custos adicionais de provisionamento.
EOF