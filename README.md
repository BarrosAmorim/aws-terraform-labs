# ☁️ AWS Terraform Labs

![AWS](https://img.shields.io/badge/AWS-232F3E?style=for-the-badge&logo=amazonwebservices&logoColor=white)
![Terraform](https://img.shields.io/badge/Terraform-844FBA?style=for-the-badge&logo=terraform&logoColor=white)
![Linux](https://img.shields.io/badge/Linux-FCC624?style=for-the-badge&logo=linux&logoColor=black)
![Git](https://img.shields.io/badge/Git-F05032?style=for-the-badge&logo=git&logoColor=white)
![VS Code](https://img.shields.io/badge/VS%20Code-007ACC?style=for-the-badge&logo=visualstudiocode&logoColor=white)

## 📖 Sobre o repositório

Este repositório documenta minha jornada de aprendizado em AWS e Terraform, com foco no desenvolvimento de competências práticas para atuar como Cloud Engineer Júnior.

A proposta é desenvolver projetos baseados em cenários reais do mercado, compreendendo não apenas como provisionar recursos na nuvem, mas também por que utilizar determinados serviços, como integrá-los e quais boas práticas devem ser adotadas.

Cada projeto representa uma oportunidade de aplicar conhecimentos, enfrentar desafios técnicos e desenvolver autonomia na construção de infraestruturas em nuvem.

## 🎯 Objetivos

- Desenvolver competências práticas em AWS e Terraform.
- Implementar infraestrutura como código (IaC).
- Compreender arquiteturas utilizadas no mercado.
- Aplicar boas práticas de segurança e otimização de custos.
- Desenvolver habilidades de troubleshooting.
- Automatizar o provisionamento de infraestrutura.
- Construir um portfólio profissional de Cloud Engineering.

## 🛠️ Tecnologias e ferramentas

| Tecnologia | Finalidade |
|---|---|
| AWS | Infraestrutura em nuvem |
| Terraform | Infrastructure as Code (IaC) |
| AWS CLI | Administração e validação de recursos AWS |
| Linux | Ambiente de desenvolvimento e execução |
| Git | Controle de versão |
| GitHub | Versionamento e portfólio |
| Visual Studio Code | Desenvolvimento e documentação |
| SSH | Acesso remoto ao servidor Linux |

## 🖥️ Ambiente de desenvolvimento

Utilizo um Raspberry Pi 5 como servidor Linux local para desenvolver e executar meus projetos de infraestrutura como código.

O acesso ao servidor é realizado a partir de um computador Windows, utilizando o Visual Studio Code com Remote SSH. Dessa forma, consigo trabalhar diretamente em um ambiente Linux sem depender de máquinas virtuais locais.

| Componente | Configuração |
|---|---|
| Servidor | Raspberry Pi 5 |
| Memória RAM | 8 GB |
| Sistema operacional | Debian Linux |
| Arquitetura | ARM64 (aarch64) |
| Estação de trabalho | Windows 11 |
| Editor | Visual Studio Code |
| Acesso remoto | Remote SSH |
| Infraestrutura em nuvem | AWS |
| Infrastructure as Code | Terraform |

### Fluxo de trabalho

```text
┌──────────────────────────────┐
│          Windows 11          │
│      Visual Studio Code      │
└──────────────┬───────────────┘
               │
          Remote SSH
               │
               ▼
┌──────────────────────────────┐
│        Raspberry Pi 5        │
│        Debian / ARM64        │
│                              │
│   Git | Terraform | AWS CLI  │
└───────┬──────────────┬───────┘
        │              │
        ▼              ▼
┌──────────────┐  ┌──────────────┐
│    GitHub    │  │  AWS Cloud   │
│              │  │              │
│ Versionamento│  │Infraestrutura│
│ Documentação │  │Provisionada  │
└──────────────┘  └──────────────┘
```

O Raspberry Pi centraliza a execução das ferramentas e o desenvolvimento dos projetos, enquanto os recursos de infraestrutura são provisionados na AWS.

## 🗺️ Trilha de aprendizagem

A formação está organizada em três fases, evoluindo gradualmente dos fundamentos de infraestrutura até projetos mais completos.

| Fase | Referência | Nível | Status |
|---|---|---|---|
| 01 | CloudAcademy — Terraform AWS | Iniciante | 🟡 Em preparação |
| 02 | TechiesCamp — DevOps Projects | Iniciante / Intermediário | ⚪ Planejado |
| 03 | NotHarshhaa — AWS Projects | Intermediário | ⚪ Planejado |

## 📂 Projetos

Os projetos serão adicionados conforme o avanço dos estudos.

| ID | Projeto | Referência | Status |
|---|---|---|---|
| 01 | Exercise 1 | CloudAcademy | ⚪ Não iniciado |

## 📐 Metodologia

Cada projeto será desenvolvido seguindo um processo estruturado:

1. Compreensão do problema empresarial.
2. Levantamento dos requisitos.
3. Estudo dos serviços AWS envolvidos.
4. Desenho da arquitetura.
5. Avaliação de custos e segurança.
6. Implementação com Terraform.
7. Provisionamento e validação.
8. Troubleshooting.
9. Documentação técnica.
10. Remoção dos recursos.
11. Registro dos conhecimentos adquiridos.

O objetivo não é apenas reproduzir projetos existentes, mas compreender as decisões técnicas envolvidas em cada implementação.

## 🔐 Segurança e boas práticas

Durante o desenvolvimento dos projetos, serão adotadas as seguintes práticas:

- Não armazenar credenciais AWS no código.
- Não versionar arquivos de estado do Terraform.
- Priorizar o princípio do menor privilégio.
- Revisar os planos de execução antes do provisionamento.
- Avaliar os custos dos serviços utilizados.
- Evitar a exposição desnecessária de recursos.
- Remover os recursos de laboratório após os testes.
- Documentar as decisões técnicas e os problemas encontrados.

## 🎓 Certificações

| Certificação | Status |
|---|---|
| AWS Certified Cloud Practitioner — CLF-C02 | ✅ Conquistada |
| AWS Certified Solutions Architect – Associate — SAA-C03 | 📚 Em preparação |

## 📚 Referências

### Projetos de estudo

- [CloudAcademy — Terraform AWS](https://github.com/cloudacademy/terraform-aws)
- [TechiesCamp — DevOps Projects](https://github.com/techiescamp/devops-projects)
- [NotHarshhaa — AWS Projects](https://github.com/NotHarshhaa/AWS-Projects)

### Documentação oficial

- [AWS Documentation](https://docs.aws.amazon.com/)
- [Terraform Documentation](https://developer.hashicorp.com/terraform/docs)
- [AWS CLI Documentation](https://docs.aws.amazon.com/cli/)

Os projetos são desenvolvidos para fins educacionais, respeitando as licenças e atribuindo os devidos créditos às fontes originais.

## 👨‍💻 Autor

**Rafael Barros**

AWS Certified Cloud Practitioner | Cloud Engineering | Terraform | Infrastructure as Code

[GitHub — BarrosAmorim](https://github.com/BarrosAmorim)

---

🚀 Aprendizado contínuo, construindo infraestrutura como código, um projeto de cada vez.