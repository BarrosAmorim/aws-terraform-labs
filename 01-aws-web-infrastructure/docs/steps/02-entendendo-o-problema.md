# 02 — Entendendo o problema

## Contexto

Para este projeto, estou simulando uma situação em que uma empresa precisa disponibilizar um servidor web na AWS para realizar testes de desenvolvimento.

Nesse cenário, a infraestrutura é criada manualmente pelo console da AWS, o que dificulta a repetição das configurações e aumenta a possibilidade de erros.

## Solução proposta

Para resolver esse problema, decidi utilizar o Terraform para criar e gerenciar a infraestrutura através de código.

Com essa abordagem, pretendo:

- Reduzir os erros de configuração manual.
- Diminuir o tempo necessário para criar a infraestrutura.
- Facilitar a criação de novos ambientes.
- Manter o histórico das alterações através do Git e GitHub.
- Controlar os custos dos recursos utilizados.

## Minha responsabilidade no projeto

Assumindo o papel de Cloud Engineer Júnior, serei responsável por planejar, implementar, testar e documentar a infraestrutura.

Também pretendo avaliar os custos de cada recurso e escolher configurações econômicas que atendam às necessidades do projeto.

## O que aprendi nesta etapa

Entendi que utilizar infraestrutura como código permite recriar um ambiente sem precisar repetir manualmente todas as configurações no console da AWS.

Também compreendi que o Terraform permite definir como quero que a infraestrutura esteja configurada, enquanto a ferramenta identifica as operações necessárias para alcançar esse resultado.

Percebi que manter a infraestrutura versionada facilita o acompanhamento das alterações e reduz a possibilidade de configurações diferentes entre ambientes.