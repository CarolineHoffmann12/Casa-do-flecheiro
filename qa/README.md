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

---

## Validação do módulo financeiro

### Histórico de valores das mensalidades

Foi realizada uma rodada de testes para validar
a integridade, a consistência e a segurança da tabela
historico_valores_mensalidades.

A execução contemplou testes funcionais, testes
de segurança e verificação dos dados residuais.

| Categoria | Executados | Aprovados | Reprovados |
|---|---:|---:|---:|
| Testes funcionais | 12 | 12 | 0 |
| Testes de segurança | 7 | 7 | 0 |
| Verificação de dados residuais | 1 | 1 | 0 |
| Total | 20 | 20 | 0 |

**Taxa de aprovação: 100%.**

### Documentação do módulo financeiro

- [Casos de teste](test-cases/casos-teste-historico-valores-mensalidades.md)
- [Relatório de execução](test-execution/relatorio-execucao-historico-valores-mensalidades.md)
- [Evidências de execução](evidence/mensalidades/evidencias-execucao.md)
- [Estrutura SQL das mensalidades](../supabase/historico_valores_mensalidades.sql)
- [Estrutura SQL de auditoria](../supabase/historico_acoes.sql)

---

## Indicadores acumulados de qualidade

| Rodada de testes | Executados | Aprovados | Reprovados |
|---|---:|---:|---:|
| Restauração do banco de dados | 46 | 46 | 0 |
| Histórico de valores das mensalidades | 20 | 20 | 0 |
| Total acumulado | 66 | 66 | 0 |

**Taxa de aprovação acumulada: 100%.**

Os indicadores representam as rodadas de testes
documentadas até 03/12/2026, não correspondendo
à cobertura integral do sistema.

## Competências adicionais demonstradas

- Testes funcionais de banco de dados.
- Testes positivos e negativos.
- Validação de restrições CHECK.
- Validação de chaves estrangeiras.
- Validação de índices únicos parciais.
- Testes de integridade de dados financeiros.
- Testes de controle de acesso.
- Validação de Row Level Security (RLS).
- Simulação de usuários e permissões.
- Análise de códigos de erro SQLSTATE.
- Isolamento de testes por transações.
- Rastreabilidade entre casos de teste e evidências.
- Versionamento de estruturas SQL.
- Elaboração de relatórios de qualidade.

## Próximas etapas de qualidade

- Validar a tabela de histórico de ações.
- Testar as funções administrativas financeiras.
- Validar as regras de reajuste das mensalidades.
- Testar a geração automática de mensalidades.
- Validar pagamentos integrais e parciais.
- Testar a distribuição dos pagamentos.
- Validar a auditoria automática.
- Executar testes de concorrência e atomicidade.
- Executar testes de integração com o Supabase.
- Executar testes de interface.
- Executar testes de regressão.


---

## Validação do Histórico de Ações — Auditoria

### Identificação

- Data de execução: 07/12/2026
- Tabela avaliada: public.historico_acoes
- Ambiente: Supabase / PostgreSQL
- Tipo de execução: Manual
- Status: Concluído

### Objetivo

Validar a estrutura, as restrições de integridade e os
controles de acesso da tabela responsável pelo armazenamento
dos registros de auditoria do sistema.

### Escopo validado

- Registro de ações de criação e atualização.
- Registro de cancelamentos com justificativa.
- Registro de inativação e reativação.
- Validação dos tipos de ação permitidos.
- Validação de justificativas nulas, vazias ou contendo espaços.
- Validação da identificação textual da tabela afetada.
- Integridade referencial dos administradores.
- Controle de acesso por Row Level Security (RLS).
- Bloqueio de inserções, atualizações e exclusões diretas.
- Bloqueio de consultas por usuários anônimos.
- Verificação de dados residuais.

### Resultados

| Categoria | Executados | Aprovados | Reprovados |
|---|---:|---:|---:|
| Testes funcionais | 12 | 12 | 0 |
| Testes de segurança | 7 | 7 | 0 |
| Verificação de dados residuais | 1 | 1 | 0 |
| Total | 20 | 20 | 0 |

Taxa de aprovação dos cenários executados: 100%.

### Documentação

- [Casos de teste — Histórico de ações](test-cases/casos-teste-historico-acoes.md)
- [Relatório de execução — Histórico de ações](test-execution/relatorio-execucao-historico-acoes.md)
- [Evidências de execução — Auditoria](evidence/auditoria/evidencias-execucao.md)
- [Estrutura SQL — Histórico de ações](../supabase/historico_acoes.sql)

### Competências aplicadas

- Planejamento e execução de testes manuais.
- Elaboração de casos de teste.
- Testes positivos e negativos.
- Testes de banco de dados.
- Validação de restrições CHECK.
- Validação de integridade referencial.
- Testes de segurança e controle de acesso.
- Validação de políticas RLS.
- Manipulação e validação de dados JSONB.
- Análise de códigos de erro SQLSTATE.
- Controle de transações.
- Documentação de evidências.
- Rastreabilidade de testes.
- Identificação de riscos e limitações.

### Limitações e pendências

- Autenticação simulada diretamente pelo SQL Editor.
- Geração automática dos registros de auditoria ainda pendente.
- Testes de integração com a aplicação ainda pendentes.
- Necessidade de aprimoramento das validações de caracteres
  de espaçamento.
- Validação futura da identificação do administrador responsável
  pelas operações.
- Validação futura da atomicidade entre operações administrativas
  e registros de auditoria.

---

## Indicadores acumulados de QA — 07/12/2026

| Módulo ou etapa | Executados | Aprovados | Reprovados |
|---|---:|---:|---:|
| Restauração do banco de dados | 46 | 46 | 0 |
| Histórico de valores das mensalidades | 20 | 20 | 0 |
| Histórico de ações | 20 | 20 | 0 |
| Total acumulado | 86 | 86 | 0 |

- Taxa de aprovação acumulada: 100%.
- Casos de teste executados: 86.
- Casos de teste aprovados: 86.
- Casos de teste reprovados: 0.

Os indicadores representam os cenários efetivamente executados
até a data informada, não a cobertura integral do sistema.

## Próximas etapas de QA

- Validação da estrutura das tabelas financeiras restantes.
- Testes das regras de negócio das mensalidades.
- Testes de pagamentos integrais e parciais.
- Testes de distribuição de pagamentos.
- Testes de créditos financeiros.
- Testes de cancelamentos e correções financeiras.
- Testes de geração automática de auditoria.
- Testes de atomicidade e concorrência.
- Testes de integração entre frontend e backend.
- Testes de regressão.
- Testes de usabilidade e responsividade.
- Testes end-to-end.

## Validação das configurações do controle financeiro

### Identificação

- Data: 08/12/2026
- Etapa: 141.2
- Ambiente: Supabase — Casa-do-Flecheiro1
- Status: Concluído

### Escopo da validação

- Inclusão do campo data_inicio_financeiro.
- Validação de datas válidas e valores nulos.
- Bloqueio de datas infinitas positivas e negativas.
- Independência entre as datas de controle.
- Bloqueio de alterações diretas por usuários autenticados.
- Verificação de dados residuais.

### Resultados

| Indicador | Quantidade |
|---|---:|
| Testes executados | 7 |
| Testes aprovados | 7 |
| Testes reprovados | 0 |
| Defeitos identificados | 0 |
| Taxa de aprovação | 100% |

### Documentação relacionada

- [Casos de teste](test-cases/casos-teste-configuracoes-financeiro.md)
- [Relatório de execução](test-execution/relatorio-execucao-configuracoes-financeiro.md)
- [Evidências de execução](evidence/configuracoes-financeiro/evidencias-execucao.md)
- [Código SQL](../supabase/configuracoes_financeiro.sql)

### Indicadores acumulados de qualidade

| Rodada de testes | Executados | Aprovados | Reprovados |
|---|---:|---:|---:|
| Restauração do banco de dados | 46 | 46 | 0 |
| Histórico de valores das mensalidades | 20 | 20 | 0 |
| Histórico de ações | 20 | 20 | 0 |
| Configurações do controle financeiro | 7 | 7 | 0 |
| Total | 93 | 93 | 0 |

### Considerações técnicas

A estrutura de configurações foi validada nos cenários
executados, permitindo a definição independente da data
de início do controle financeiro.

A data oficial permanece indefinida.

A autenticação foi simulada no SQL Editor e o CT-CFG-001
foi aprovado mediante confirmação, sem evidência visual.

As funções protegidas, as regras de negócio financeiras
e a integração com a aplicação serão implementadas e
validadas nas próximas etapas.

Os indicadores acumulados representam os cenários
executados, não a cobertura integral do sistema.


---

## Validação da estrutura de lançamentos financeiros

### Identificação

- Data de execução: 10/12/2026
- Etapa: 141.3.6
- Módulo: Financeiro
- Tabela: public.lancamentos_financeiros
- Ambiente: Supabase / PostgreSQL
- Responsável: Caroline Hoffmann Ferreira

### Objetivo

Validar a integridade, a consistência e a segurança
da estrutura de armazenamento dos lançamentos
financeiros do sistema Casa do Flecheiro 2.0.

### Documentação

- [Estrutura SQL](../supabase/lancamentos_financeiros.sql)
- [Casos de teste](test-cases/casos-teste-lancamentos-financeiros.md)
- [Relatório de execução](test-execution/relatorio-execucao-lancamentos-financeiros.md)
- [Evidências de execução](evidence/lancamentos-financeiros/evidencias-execucao.md)

### Escopo validado

- Inserção de lançamentos financeiros válidos.
- Validação das categorias financeiras.
- Validação dos valores monetários.
- Análise de valores-limite.
- Validação das datas de recebimento.
- Identificação da origem dos lançamentos.
- Vinculação das mensalidades aos membros.
- Validação de nomes externos e descrições.
- Consistência dos dados de cancelamento.
- Integridade referencial.
- Proteção contra exclusões.
- Unicidade dos identificadores das solicitações.
- Validação da estrutura JSONB.
- Segurança e permissões de acesso.
- Políticas de Row Level Security (RLS).
- Verificação de dados residuais.

### Resultados da execução

| Indicador | Resultado |
|---|---:|
| Casos de teste planejados | 59 |
| Casos de teste executados | 59 |
| Casos de teste aprovados | 59 |
| Casos de teste reprovados | 0 |
| Casos de teste bloqueados | 0 |
| Casos de teste pendentes | 0 |
| Reexecuções para complementação de evidência | 1 |
| Divergências investigadas | 1 |
| Taxa de aprovação | 100% |

### Ocorrências durante a execução

#### CT-FIN-007 — Complementação de evidência

O caso de teste referente à rejeição de valores
monetários iguais a zero foi reexecutado para
confirmar o código SQLSTATE e a restrição acionada.

Resultado confirmado:

- SQLSTATE: 23514.
- Restrição: financeiro_valor_positivo.
- Status final: PASS.

A reexecução não foi contabilizada como um novo
caso de teste.

#### CT-FIN-059 — Investigação de divergência

Durante a verificação de dados residuais, foi
identificada uma divergência na quantidade de
registros da tabela configuracoes.

A investigação confirmou que a ausência do registro
já havia sido documentada anteriormente no CT-CFG-007.

A expectativa do teste foi revisada com base na
evidência histórica disponível.

- Regressão confirmada: não.
- Alterações no banco durante a investigação: nenhuma.
- Status final: PASS.

A ausência da configuração inicial permanece como
uma pendência funcional para a implantação.

### Limitações da validação

- Autenticação simulada diretamente no SQL Editor.
- CT-FIN-041 validado por inspeção estrutural.
- Integridade residual verificada por contagens.
- Ausência de testes de desempenho e concorrência.
- Ausência de testes de integração com o frontend.
- Funções financeiras protegidas ainda não implementadas.
- Arquivo SQL consolidado ainda não validado em uma
  nova instalação independente.

### Pendências para continuidade

- Configuração inicial das datas oficiais de controle.
- Validação das datas e da precisão monetária.
- Implementação das funções financeiras protegidas.
- Idempotência das solicitações.
- Identificação e confirmação de lançamentos semelhantes.
- Tratamento de operações concorrentes.
- Correção e cancelamento de lançamentos financeiros.
- Auditoria automática das operações.
- Geração e controle das mensalidades.
- Distribuição dos pagamentos.
- Relatórios financeiros.
- Integração com a aplicação.
- Testes funcionais, de integração e de regressão.

### Status

- Estrutura do banco: APROVADA NO ESCOPO TESTADO.
- Rodada de testes: CONCLUÍDA.
- Módulo financeiro: EM DESENVOLVIMENTO.
- Liberação para produção: NÃO REALIZADA.

---

## Consolidação dos resultados de QA — 10/12/2026

| Rodada de validação | Executados | Aprovados | Reprovados |
|---|---:|---:|---:|
| Restauração do banco | 46 | 46 | 0 |
| Histórico de valores das mensalidades | 20 | 20 | 0 |
| Histórico de auditoria | 20 | 20 | 0 |
| Configurações financeiras | 7 | 7 | 0 |
| Lançamentos financeiros | 59 | 59 | 0 |
| **Total acumulado** | **152** | **152** | **0** |

Taxa acumulada de aprovação: 100%.

Os indicadores representam os casos de teste
documentados nas respectivas rodadas de validação.

A taxa de aprovação não representa cobertura integral
do sistema ou ausência de defeitos não identificados.

A documentação de QA será atualizada continuamente
conforme a evolução do projeto Casa do Flecheiro 2.0.
