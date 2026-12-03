# Quality Assurance — Casa do Flecheiro 2.0

## Sobre o projeto

O Casa do Flecheiro é um sistema de gestão administrativa
em desenvolvimento, destinado à organização de membros,
registros de frequência, históricos individuais e
controle financeiro.

O projeto contempla uma arquitetura com interface
responsiva e banco de dados PostgreSQL, utilizando
a plataforma Supabase.

Esta seção do repositório é destinada à documentação
das atividades de Quality Assurance (QA), com foco
na qualidade, segurança, confiabilidade e integridade
das informações do sistema.

## Objetivos de QA

- Validar os requisitos funcionais.
- Verificar as regras de negócio.
- Identificar comportamentos inadequados.
- Validar os mecanismos de controle de acesso.
- Garantir a rastreabilidade dos testes.
- Avaliar a integridade dos dados.
- Reduzir riscos de regressão.
- Documentar resultados e evidências.

## Tecnologias e ferramentas

| Tecnologia | Aplicação |
|---|---|
| PostgreSQL | Banco de dados e validação de estruturas |
| SQL | Execução de testes e consultas |
| Supabase | Backend e ambiente de testes |
| Row Level Security | Controle de acesso aos dados |
| Visual Studio Code | Desenvolvimento e documentação |
| Markdown | Documentação técnica |
| Git | Controle de versão |
| GitHub | Versionamento e rastreabilidade |

## Estratégias de testes

- Testes manuais.
- Testes funcionais.
- Testes positivos e negativos.
- Testes de segurança e controle de acesso.
- Testes de integridade de dados.
- Testes estruturais.
- Testes de regressão.
- Testes de idempotência.
- Testes de validação de restauração.

## Rodada de testes — Restauração do banco de dados

A primeira rodada documentada de testes teve como
objetivo validar a recuperação e a restauração da
estrutura do banco de dados em um ambiente independente.

Foram avaliadas estruturas, funções, políticas de
segurança, permissões, regras de negócio e operações
relacionadas ao cadastro de membros e à frequência
coletiva.

### Resultados

| Indicador | Resultado |
|---|---:|
| Casos executados | 46 |
| Casos aprovados | 46 |
| Casos reprovados | 0 |
| Taxa de aprovação | 100% |

### Distribuição dos testes

| Categoria | Quantidade |
|---|---:|
| Validação estrutural e restauração | 15 |
| Controle de acesso | 5 |
| Cadastro e histórico de membros | 9 |
| Frequência coletiva | 16 |
| Integridade após execução | 1 |
| Total | 46 |

Os resultados referem-se exclusivamente ao escopo
da rodada executada, não representando uma validação
integral do sistema.

## Documentação de QA

| Documento | Descrição |
|---|---|
| [Plano de testes](test-plans/plano-testes-restauracao.md) | Objetivos, escopo, estratégia e critérios de aprovação |
| [Casos de teste](test-cases/casos-teste-restauracao.md) | Cenários, resultados esperados e obtidos |
| [Relatório de execução](test-execution/relatorio-execucao-restauracao.md) | Métricas, resultados e limitações |
| [Relatório técnico de restauração](test-execution/relatorio-restauracao-banco.md) | Processo de recuperação e validação estrutural |
| [Controle de evidências](evidence/README.md) | Padronização e organização das evidências |
| [Evidências de execução](evidence/restauracao/evidencias-execucao.md) | Registros textuais de resultados originais |

## Competências aplicadas

- Planejamento e documentação de testes.
- Análise de requisitos e regras de negócio.
- Elaboração de cenários positivos e negativos.
- Execução manual de testes SQL.
- Validação de permissões de acesso.
- Análise de resultados e mensagens de erro.
- Validação de relacionamentos e restrições.
- Utilização de transações e ROLLBACK.
- Validação de idempotência.
- Comparação de estruturas de banco de dados.
- Análise de riscos e limitações.
- Elaboração de relatórios técnicos.
- Controle de versão com Git e GitHub.

## Segurança e privacidade

Os testes foram realizados em ambiente independente,
utilizando dados fictícios.

A documentação pública não deverá conter credenciais,
tokens, informações pessoais de membros ou dados
sensíveis do ambiente principal.

## Próximas etapas

- [ ] Complementar os procedimentos dos casos de teste.
- [ ] Recuperar e organizar evidências adicionais.
- [ ] Validar o módulo de obrigações.
- [ ] Validar os mecanismos de auditoria.
- [ ] Executar testes do módulo financeiro.
- [ ] Executar testes de mensalidades e pagamentos.
- [ ] Validar a integração entre frontend e backend.
- [ ] Executar testes de interface e responsividade.
- [ ] Ampliar os testes de segurança.
- [ ] Implementar testes automatizados.

## Status

Projeto em desenvolvimento.

A documentação de QA será atualizada progressivamente
conforme novas funcionalidades forem implementadas
e novas rodadas de testes forem executadas.

## Responsável

Caroline Hoffmann Ferreira

Estudante de Análise e Desenvolvimento de Sistemas,
com foco em Quality Assurance e Testes de Software.
