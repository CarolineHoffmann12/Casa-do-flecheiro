
# Casa do Flecheiro | Sistema de Gestão Web

![Status](https://img.shields.io/badge/Status-Em%20desenvolvimento-orange)
![QA](https://img.shields.io/badge/QA-152%20testes%20aprovados-brightgreen)
![Database](https://img.shields.io/badge/Database-PostgreSQL-blue)
![Backend](https://img.shields.io/badge/Backend-Supabase-green)

## Sobre o projeto

O Casa do Flecheiro é um sistema de gestão web desenvolvido
para atender às necessidades reais de organização administrativa,
controle de membros, frequência e gerenciamento financeiro
de uma instituição religiosa.

Inicialmente desenvolvido como um protótipo utilizando HTML,
CSS, JavaScript e LocalStorage, o projeto evoluiu para uma
aplicação com banco de dados relacional, controle de acesso,
regras de negócio e processos estruturados de garantia
da qualidade de software.

O desenvolvimento contempla desde o levantamento de requisitos
até a implementação, validação, documentação técnica
e versionamento de código.

## Versão atual

A versão 2.0 encontra-se em desenvolvimento na branch
feature/mobile-redesign.

**[Acessar a versão 2.0 em desenvolvimento](../../tree/feature/mobile-redesign)**

A branch main preserva o protótipo original e apresenta
a evolução do projeto.

## Objetivos do projeto

- Desenvolver uma solução para uma necessidade real.
- Aplicar conceitos de desenvolvimento de software.
- Estruturar um banco de dados relacional.
- Implementar mecanismos de segurança e controle de acesso.
- Aplicar práticas de Quality Assurance (QA).
- Garantir a rastreabilidade dos requisitos e testes.
- Desenvolver uma interface responsiva para desktop e mobile.

## Tecnologias utilizadas

| Tecnologia | Aplicação |
|---|---|
| HTML5 | Estruturação das interfaces |
| CSS3 | Estilização e responsividade |
| JavaScript | Lógica e funcionalidades |
| PostgreSQL | Banco de dados relacional |
| SQL | Modelagem, consultas e validações |
| Supabase | Infraestrutura de backend e banco de dados |
| Git | Controle de versão |
| GitHub | Versionamento e documentação |
| Markdown | Documentação técnica e de QA |
| VS Code | Ambiente de desenvolvimento |

## Escopo funcional

O sistema contempla os seguintes módulos, em diferentes
estágios de desenvolvimento:

- Autenticação e controle de acesso administrativo.
- Cadastro e gerenciamento de membros.
- Histórico de situação dos membros.
- Registro de obrigações.
- Controle coletivo de frequência.
- Gerenciamento de categorias de encontros.
- Controle de mensalidades.
- Registro de doações e outras entradas financeiras.
- Histórico de alterações e auditoria.
- Relatórios administrativos e financeiros.

## Quality Assurance (QA)

A garantia da qualidade é parte integrante do processo
de desenvolvimento do projeto.

As atividades realizadas incluem:

- Levantamento e análise de requisitos.
- Definição de regras de negócio.
- Planejamento de testes.
- Elaboração de casos de teste.
- Execução de testes positivos e negativos.
- Análise de valores-limite.
- Testes de integridade de dados.
- Testes de integridade referencial.
- Validação de permissões e controle de acesso.
- Validação de políticas Row Level Security (RLS).
- Investigação de divergências.
- Reexecução de testes.
- Registro de evidências.
- Elaboração de relatórios de execução.
- Rastreabilidade dos resultados.

### Indicadores de qualidade

Última atualização: 10/12/2026.

| Rodada de testes | Executados | Aprovados |
|---|---:|---:|
| Restauração do banco de dados | 46 | 46 |
| Histórico de valores das mensalidades | 20 | 20 |
| Histórico de auditoria | 20 | 20 |
| Configurações financeiras | 7 | 7 |
| Lançamentos financeiros | 59 | 59 |
| **Total** | **152** | **152** |

- Casos de teste executados: 152.
- Casos de teste aprovados: 152.
- Casos reprovados ao encerramento das rodadas: 0.
- Taxa de aprovação no escopo avaliado: 100%.

Os indicadores correspondem exclusivamente aos cenários
documentados e executados, não representando cobertura
integral do sistema ou ausência de defeitos.

### Documentação de QA

- [Documentação geral de QA](../../tree/feature/mobile-redesign/qa)
- [Planos de teste](../../tree/feature/mobile-redesign/qa/test-plans)
- [Casos de teste](../../tree/feature/mobile-redesign/qa/test-cases)
- [Relatórios de execução](../../tree/feature/mobile-redesign/qa/test-execution)
- [Evidências de execução](../../tree/feature/mobile-redesign/qa/evidence)
- [Estrutura SQL](../../tree/feature/mobile-redesign/supabase)

## Banco de dados e segurança

A arquitetura utiliza PostgreSQL por meio do Supabase.

Entre os recursos implementados e avaliados estão:

- Chaves primárias e estrangeiras.
- Restrições de integridade.
- Restrições CHECK e UNIQUE.
- Índices de banco de dados.
- Políticas Row Level Security (RLS).
- Controle de permissões.
- Validação de dados.
- Estruturas de histórico e auditoria.
- Transações e rollback.

A estrutura de segurança e as regras de negócio
continuam sendo desenvolvidas e validadas.

## Metodologia de desenvolvimento

O projeto segue um processo incremental:

1. Levantamento de requisitos.
2. Definição das regras de negócio.
3. Planejamento da implementação.
4. Desenvolvimento.
5. Validação estrutural.
6. Planejamento e execução de testes.
7. Investigação de divergências.
8. Documentação dos resultados.
9. Versionamento com Git e GitHub.

## Status do desenvolvimento

- [x] Desenvolvimento do protótipo inicial.
- [x] Levantamento de requisitos.
- [x] Organização da estrutura do projeto.
- [x] Configuração do ambiente Supabase.
- [x] Validação da restauração do banco de dados.
- [x] Estruturação da documentação de QA.
- [ ] Conclusão da modelagem do banco de dados.
- [ ] Implementação completa das regras financeiras.
- [ ] Integração completa entre frontend e backend.
- [ ] Conclusão da interface responsiva.
- [ ] Testes de integração e regressão do sistema.
- [ ] Validação final e implantação.

O sistema encontra-se em desenvolvimento e ainda não
foi liberado para utilização em produção.

## Privacidade e segurança dos dados

O projeto considera a necessidade de proteção dos dados
pessoais e das informações administrativas da instituição.

Os cenários de teste utilizam registros fictícios e
temporários para validação das funcionalidades.

A revisão de segurança e privacidade faz parte das
atividades previstas antes da implantação.


### Limitações conhecidas

O protótipo utiliza autenticação simulada no frontend,
exclusivamente para fins de desenvolvimento e demonstração.

A integração com a autenticação do Supabase está prevista
nas próximas etapas do projeto.

Foi realizada uma revisão preventiva de segurança e
privacidade dos arquivos versionados e do histórico
de commits, incluindo buscas por padrões de credenciais,
tokens e possíveis dados pessoais.

Essa revisão não substitui uma auditoria completa
de segurança.

O protótipo não deve ser utilizado com dados reais
ou em ambiente de produção.

## Desenvolvido por

**Caroline Hoffmann Ferreira**

- Graduada em Psicologia.
- Estudante de Análise e Desenvolvimento de Sistemas.
- Em transição de carreira para Tecnologia.
- Interesse profissional em Quality Assurance (QA),
  testes de software, programação e desenvolvimento
  de sistemas.
- Em constante aprimoramento de conhecimentos em
  desenvolvimento web, banco de dados, lógica de
  programação e engenharia de software.

[Perfil no GitHub](https://github.com/CarolineHoffmann12)

Projeto de desenvolvimento e aprendizado contínuo,
com foco na aplicação prática de engenharia de software
e garantia da qualidade.
