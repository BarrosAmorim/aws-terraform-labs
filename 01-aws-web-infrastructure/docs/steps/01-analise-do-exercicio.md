# 01 — Análise do exercício original

## Objetivo

Antes de começar a escrever o código Terraform, analisei o primeiro exercício do repositório CloudAcademy/terraform-aws para entender qual infraestrutura será construída e quais serviços da AWS serão utilizados.

## Análise da infraestrutura

Durante a análise, identifiquei os seguintes componentes:

- VPC.
- Duas subnets públicas em diferentes zonas de disponibilidade.
- Internet Gateway.
- Route Table.
- Security Group.
- Instância EC2.
- Servidor web Nginx.

O objetivo é disponibilizar um servidor web na internet, criando toda a infraestrutura através do Terraform, sem precisar configurar cada recurso manualmente pelo console da AWS.

## Melhorias que pretendo implementar

Após analisar o exercício original, identifiquei alguns pontos que pretendo melhorar durante o desenvolvimento do projeto:

- Configurar a região AWS através de uma variável, permitindo reutilizar o código em outras regiões.
- Buscar automaticamente as zonas de disponibilidade da região escolhida.
- Buscar automaticamente uma AMI oficial, compatível com a instância EC2 e sem cobrança adicional de licença.
- Configurar o tipo de instância EC2 através de uma variável.
- Utilizar HTTPS na consulta do meu endereço IP público.
- Restringir o acesso SSH ao meu endereço IP público.
- Separar os arquivos Terraform para facilitar a organização e manutenção do código.
- Padronizar as tags para facilitar a identificação dos recursos.
- Automatizar a instalação e configuração do Nginx.
- Documentar cada etapa do desenvolvimento.
- Registrar evidências da criação e do funcionamento da infraestrutura.

Com essas melhorias, pretendo deixar o código mais organizado, seguro e fácil de reutilizar em outros projetos.

## Controle de custos

Como estou utilizando minha própria conta AWS para desenvolver este projeto, uma das minhas prioridades será manter os custos o mais baixo possível.

Para isso, pretendo adotar as seguintes práticas:

- Priorizar regiões AWS com preços mais acessíveis.
- Utilizar sistemas operacionais sem cobrança adicional de licença.
- Escolher uma instância EC2 econômica que atenda às necessidades do projeto.
- Avaliar a utilização de instâncias ARM quando forem compatíveis e mais econômicas.
- Utilizar apenas o armazenamento necessário.
- Aproveitar os benefícios do AWS Free Tier disponíveis na minha conta.
- Evitar a criação de recursos desnecessários.
- Estimar os custos antes de criar a infraestrutura.
- Acompanhar os gastos durante o desenvolvimento.
- Destruir os recursos após finalizar os testes e registrar as evidências.

Quero aprender não apenas a criar uma infraestrutura na AWS, mas também a escolher configurações que ofereçam um bom equilíbrio entre custo, segurança e funcionamento.

## Limitações da infraestrutura

Durante a análise, observei que, apesar de existirem duas subnets em zonas de disponibilidade diferentes, apenas uma instância EC2 será utilizada.

Isso significa que, caso essa instância fique indisponível, o servidor web também ficará inacessível.

Como este é meu primeiro projeto desta formação, decidi manter uma infraestrutura simples, focando no aprendizado dos fundamentos da AWS e do Terraform.

A infraestrutura será utilizada para fins de estudo e não será considerada um ambiente de produção.

## O que aprendi nesta etapa

Com essa análise, consegui entender melhor quais recursos serão necessários para disponibilizar um servidor web na AWS.

Também compreendi que utilizar duas zonas de disponibilidade na rede não significa que a aplicação possui alta disponibilidade.

Percebi que, antes de começar a implementação de uma infraestrutura, é importante:

- Entender o problema que preciso resolver.
- Conhecer os recursos que serão utilizados.
- Identificar possíveis melhorias.
- Avaliar as limitações da arquitetura.
- Considerar a segurança dos recursos.
- Avaliar os custos envolvidos.
- Planejar a implementação antes de escrever o código.

Essa análise será a base para as próximas etapas do projeto.

## Referência

Este projeto foi inspirado no Exercise 1 do repositório abaixo, com adaptações voltadas ao meu aprendizado, à organização do código, à segurança e à redução de custos.

- [CloudAcademy — Terraform AWS](https://github.com/cloudacademy/terraform-aws)