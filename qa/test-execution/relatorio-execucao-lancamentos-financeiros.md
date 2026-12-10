
# Relatório de Execução de Testes — Lançamentos Financeiros

## 1. Identificação

- Projeto: Casa do Flecheiro 2.0
- Módulo: Financeiro
- Responsável: Caroline Hoffmann Ferreira
- Data de execução: 10/12/2026
- Ambiente: Supabase / PostgreSQL
- Ferramenta: Supabase SQL Editor
- Tabela avaliada: public.lancamentos_financeiros
- Etapa: 141.3.6 — Testes de integridade e segurança

## 2. Objetivo

Apresentar os resultados obtidos durante a execução dos
testes de integridade, consistência e segurança da estrutura
de armazenamento dos lançamentos financeiros.

O relatório registra os resultados individuais, as métricas
de qualidade, as divergências identificadas, as investigações
realizadas e as limitações da implementação atual.

## 3. Ambiente de execução

Os testes foram realizados diretamente no banco de dados
PostgreSQL, utilizando o SQL Editor do Supabase.

Foram utilizados os seguintes perfis:

- postgres: preparação dos dados e validações estruturais.
- authenticated: simulação de usuários autenticados.
- anon: simulação de usuários não autenticados.

As operações temporárias foram executadas utilizando
transações com BEGIN e ROLLBACK.

Os testes de autorização utilizaram identidades simuladas
para verificar o comportamento das políticas RLS e das
permissões de acesso.

## 4. Resumo executivo

| Indicador | Quantidade |
|---|---:|
| Casos de teste planejados | 59 |
| Casos de teste executados | 59 |
| Casos de teste aprovados | 59 |
| Casos de teste reprovados ao encerramento | 0 |
| Casos de teste bloqueados | 0 |
| Casos de teste pendentes | 0 |
| Reexecuções para complementação de evidência | 1 |
| Divergências investigadas | 1 |
| Taxa de aprovação | 100% |

A taxa de aprovação corresponde exclusivamente aos
cenários contemplados nesta rodada de testes.

A reexecução do CT-FIN-007 não foi contabilizada como
um novo caso de teste.

## 5. Resultados individuais

### 5.1 Inserções válidas

| ID | Resultado obtido | Status |
|---|---|---|
| CT-FIN-001 | Doação anônima registrada corretamente | PASS |
| CT-FIN-002 | Doação externa registrada corretamente | PASS |
| CT-FIN-003 | Doação vinculada a membro registrada corretamente | PASS |
| CT-FIN-004 | Outra entrada registrada com descrição válida | PASS |
| CT-FIN-005 | Mensalidade vinculada a membro registrada corretamente | PASS |

### 5.2 Validação da categoria

| ID | Resultado obtido | Status |
|---|---|---|
| CT-FIN-006 | Erro 23514: financeiro_categoria_valida | PASS |

### 5.3 Validação dos valores monetários

| ID | Resultado obtido | Status |
|---|---|---|
| CT-FIN-007 | Erro 23514: financeiro_valor_positivo | PASS |
| CT-FIN-008 | Erro 23514: financeiro_valor_positivo | PASS |
| CT-FIN-009 | Erro 23514: financeiro_valor_positivo | PASS |
| CT-FIN-010 | Erro 22003: numeric field overflow | PASS |
| CT-FIN-011 | Erro 23502: valor não pode ser NULL | PASS |
| CT-FIN-012 | Erro 22003: numeric field overflow | PASS |
| CT-FIN-013 | Valor máximo de 99999999.99 aceito | PASS |
| CT-FIN-014 | Valor mínimo de 0.01 aceito | PASS |

O CT-FIN-007 foi reexecutado para confirmar o código
do erro e a restrição responsável pela rejeição.

### 5.4 Validação das datas

| ID | Resultado obtido | Status |
|---|---|---|
| CT-FIN-015 | Erro 23514: financeiro_data_valida | PASS |
| CT-FIN-016 | Erro 23514: financeiro_data_valida | PASS |
| CT-FIN-017 | Erro 23502: data_recebimento não pode ser NULL | PASS |

### 5.5 Exclusividade da origem

| ID | Resultado obtido | Status |
|---|---|---|
| CT-FIN-018 | Erro 23514: financeiro_origem_exclusiva | PASS |

### 5.6 Identificação das mensalidades

| ID | Resultado obtido | Status |
|---|---|---|
| CT-FIN-019 | Erro 23514: financeiro_mensalidade_membro | PASS |
| CT-FIN-020 | Erro 23514: financeiro_mensalidade_membro | PASS |

### 5.7 Validação do nome externo

| ID | Resultado obtido | Status |
|---|---|---|
| CT-FIN-021 | Erro 23514: financeiro_nome_externo_valido | PASS |
| CT-FIN-022 | Erro 23514: financeiro_nome_externo_valido | PASS |
| CT-FIN-023 | Erro 23514: financeiro_nome_externo_valido | PASS |

### 5.8 Validação da descrição

| ID | Resultado obtido | Status |
|---|---|---|
| CT-FIN-024 | Erro 23514: financeiro_descricao_obrigatoria | PASS |
| CT-FIN-025 | Erro 23514: financeiro_descricao_valida | PASS |
| CT-FIN-026 | Erro 23514: financeiro_descricao_valida | PASS |
| CT-FIN-027 | Erro 23514: financeiro_descricao_valida | PASS |

### 5.9 Validação dos cancelamentos

| ID | Resultado obtido | Status |
|---|---|---|
| CT-FIN-028 | Erro 23514: financeiro_cancelamento_consistente | PASS |
| CT-FIN-029 | Erro 23514: financeiro_cancelamento_consistente | PASS |
| CT-FIN-030 | Erro 23514: financeiro_cancelamento_consistente | PASS |
| CT-FIN-031 | Erro 23514: financeiro_cancelamento_consistente | PASS |
| CT-FIN-032 | Erro 23514: financeiro_cancelamento_consistente | PASS |
| CT-FIN-033 | Erro 23514: financeiro_cancelamento_consistente | PASS |
| CT-FIN-034 | Erro 23514: financeiro_cancelamento_consistente | PASS |
| CT-FIN-035 | Dados completos de cancelamento aceitos | PASS |

### 5.10 Integridade referencial

| ID | Resultado obtido | Status |
|---|---|---|
| CT-FIN-036 | Erro 23503: lancamentos_financeiros_membro_id_fkey | PASS |
| CT-FIN-037 | Erro 23503: lancamentos_financeiros_administrador_id_fkey | PASS |
| CT-FIN-038 | Erro 23503: lancamentos_financeiros_cancelado_por_fkey | PASS |

### 5.11 Proteção contra exclusões

| ID | Resultado obtido | Status |
|---|---|---|
| CT-FIN-039 | Exclusão de membro bloqueada pela chave estrangeira | PASS |
| CT-FIN-040 | Exclusão de administrador bloqueada pela chave estrangeira | PASS |
| CT-FIN-041 | Restrição ON DELETE RESTRICT confirmada e validada | PASS |

O CT-FIN-041 foi aprovado mediante inspeção estrutural
da chave estrangeira cancelado_por.

Não foi realizada uma tentativa funcional isolada de
exclusão do administrador responsável pelo cancelamento.

### 5.12 Validação das solicitações

| ID | Resultado obtido | Status |
|---|---|---|
| CT-FIN-042 | Erro 23505: lancamentos_financeiros_solicitacao_id_key | PASS |
| CT-FIN-043 | Erro 23502: solicitacao_id não pode ser NULL | PASS |
| CT-FIN-044 | Dois lançamentos semelhantes com UUIDs distintos aceitos | PASS |

### 5.13 Validação dos dados JSONB

| ID | Resultado obtido | Status |
|---|---|---|
| CT-FIN-045 | Erro 23502: dados_solicitacao não pode ser SQL NULL | PASS |
| CT-FIN-046 | Erro 23514: financeiro_solicitacao_valida | PASS |
| CT-FIN-047 | Erro 23514: financeiro_solicitacao_valida | PASS |
| CT-FIN-048 | Erro 23514: financeiro_solicitacao_valida | PASS |
| CT-FIN-049 | Erro 23514: financeiro_solicitacao_valida | PASS |
| CT-FIN-050 | Erro 23514: financeiro_solicitacao_valida | PASS |
| CT-FIN-051 | Objeto JSON vazio aceito, tipo object | PASS |

### 5.14 Segurança e permissões

| ID | Resultado obtido | Status |
|---|---|---|
| CT-FIN-052 | Administrador ativo autorizado; um registro visível | PASS |
| CT-FIN-053 | Usuário não administrador; zero registros visíveis | PASS |
| CT-FIN-054 | Administrador inativo; zero registros visíveis | PASS |
| CT-FIN-055 | Inserção direta bloqueada; erro 42501 | PASS |
| CT-FIN-056 | Atualização direta bloqueada; erro 42501 | PASS |
| CT-FIN-057 | Exclusão direta bloqueada; erro 42501 | PASS |
| CT-FIN-058 | Consulta anônima bloqueada; erro 42501 | PASS |

### 5.15 Integridade residual

| ID | Resultado obtido | Status |
|---|---|---|
| CT-FIN-059 | Estado residual compatível com a referência histórica revisada | PASS |

O CT-FIN-059 foi aprovado após investigação da divergência
identificada na quantidade de registros da tabela configuracoes.

## 6. Distribuição dos resultados

| Grupo de testes | Executados | Aprovados | Reprovados |
|---|---:|---:|---:|
| Inserções válidas | 5 | 5 | 0 |
| Categoria | 1 | 1 | 0 |
| Valores monetários | 8 | 8 | 0 |
| Datas | 3 | 3 | 0 |
| Exclusividade da origem | 1 | 1 | 0 |
| Identificação das mensalidades | 2 | 2 | 0 |
| Nome externo | 3 | 3 | 0 |
| Descrição | 4 | 4 | 0 |
| Cancelamentos | 8 | 8 | 0 |
| Integridade referencial | 3 | 3 | 0 |
| Proteção contra exclusões | 3 | 3 | 0 |
| Solicitações | 3 | 3 | 0 |
| Dados JSONB | 7 | 7 | 0 |
| Segurança e permissões | 7 | 7 | 0 |
| Integridade residual | 1 | 1 | 0 |
| **Total** | **59** | **59** | **0** |

## 7. Complementação de evidência

### 7.1 CT-FIN-007

A evidência inicial do teste de lançamento com valor
monetário zero apresentava apenas o detalhamento do erro,
sem a identificação completa da restrição acionada.

Foi realizada uma reexecução em 10/12/2026.

Resultado confirmado:

- Valor informado: 0.00.
- Código SQLSTATE: 23514.
- Restrição: financeiro_valor_positivo.
- Inserção rejeitada corretamente.

Status final: PASS.

A ressalva referente à evidência parcial foi encerrada.

## 8. Investigação de divergência

### 8.1 Identificação

- Caso de teste: CT-FIN-059.
- Data: 10/12/2026.
- Tipo: Divergência entre resultado esperado e obtido.
- Tabela relacionada: public.configuracoes.

### 8.2 Resultado inicial

A expectativa inicial previa um registro na tabela
configuracoes.

O resultado obtido apresentou zero registros.

O caso permaneceu temporariamente em investigação.

### 8.3 Investigação realizada

Foram executadas consultas adicionais para verificar:

- Perfil utilizado na sessão.
- Identidade autenticada.
- Permissões do perfil postgres.
- Existência de BYPASSRLS.
- Habilitação das políticas RLS.
- Aplicação de RLS forçada.
- Proprietário da tabela.
- Quantidade efetiva de registros.

Os resultados confirmaram:

| Indicador | Resultado |
|---|---|
| Banco atual | postgres |
| Perfil atual | postgres |
| Superusuário | false |
| BYPASSRLS | true |
| RLS habilitada | true |
| RLS forçada | false |
| Proprietário da tabela | postgres |
| Total de configurações | 0 |

A hipótese de ocultação dos registros por políticas
RLS foi descartada.

### 8.4 Análise das evidências anteriores

Foi consultada a documentação do CT-CFG-007,
realizado durante a validação das configurações financeiras.

A evidência histórica já registrava zero registros
na tabela configuracoes.

Portanto, a ausência da configuração já havia sido
documentada antes da rodada atual de testes financeiros.

### 8.5 Ação adotada

A expectativa do CT-FIN-059 foi revisada com base
na evidência histórica disponível.

Não foram realizadas alterações na estrutura,
nas permissões ou nos registros do banco durante
a investigação.

### 8.6 Classificação final

- Divergência na expectativa do caso de teste.
- Ausência de configuração previamente documentada.
- Nenhuma regressão confirmada na rodada atual.
- Status final do CT-FIN-059: PASS.

Não foi possível determinar quando ou por qual motivo
o registro de configuração deixou de existir.

A ausência da configuração permanece como uma
pendência funcional para a implantação.

## 9. Resultado da integridade residual

| Indicador | Esperado revisado | Obtido |
|---|---:|---:|
| lancamentos_financeiros | 0 | 0 |
| historico_valores_mensalidades | 0 | 0 |
| historico_acoes | 0 | 0 |
| configuracoes | 0 | 0 |
| financeiro_configurado | 0 | 0 |
| administradores | 1 | 1 |
| administradores_ativos | 1 | 1 |
| membros | 0 | 0 |
| historico_situacao_membros | 0 | 0 |
| obrigacoes | 0 | 0 |
| encontros | 0 | 0 |
| frequencias | 0 | 0 |
| categorias_encontros | 6 | 6 |
| categorias_ativas | 6 | 6 |

Resultado: 14 de 14 indicadores correspondentes
à expectativa revisada.

Não foram identificados registros temporários residuais
nas tabelas avaliadas.

O administrador permaneceu ativo e as seis categorias
de encontros foram preservadas em quantidade.

## 10. Resultados de segurança

Os testes demonstraram que:

- Administradores ativos podem consultar os lançamentos.
- Usuários não administradores não visualizam os registros.
- Administradores inativos não visualizam os registros.
- O perfil authenticated não possui permissão direta
  de INSERT, UPDATE ou DELETE.
- O perfil anon não possui permissão de SELECT.
- As restrições de integridade rejeitam os dados inválidos
  contemplados nos cenários executados.

Os resultados são referentes aos perfis e às operações
simuladas diretamente no banco de dados.

## 11. Validação estrutural complementar

Antes da execução dos casos de teste, foram verificadas
as características estruturais da tabela.

| Componente | Resultado |
|---|---:|
| Colunas | 14 |
| Restrições CHECK | 10 |
| Chaves estrangeiras | 3 |
| Chave primária | 1 |
| Restrição UNIQUE | 1 |
| Total de restrições verificadas | 15 |
| Índices explícitos | 6 |
| Índices automáticos | 2 |
| Total de índices | 8 |
| Políticas RLS | 1 |

A estrutura apresentou RLS habilitada e permissões
compatíveis com a arquitetura planejada.

O índice de similaridade foi identificado como
não exclusivo, válido e pronto para utilização.

Sua condição contempla apenas lançamentos não cancelados.

Não foram realizados testes de desempenho dos índices.

As verificações estruturais preliminares não foram
adicionadas novamente à contagem dos 59 casos de teste.

## 12. Limitações identificadas

- A autenticação foi simulada no SQL Editor.
- Não foram realizados testes de autenticação real.
- O CT-FIN-041 corresponde a uma inspeção estrutural.
- A verificação residual foi baseada em contagens.
- Não foram realizados testes de concorrência.
- Não foram realizados testes de desempenho.
- Não foram realizados testes de integração com o frontend.
- A precisão NUMERIC(10,2) pode provocar arredondamento
  antes da aplicação das restrições.
- A validação JSONB verifica o tipo do objeto, mas não
  garante seu conteúdo ou sua imutabilidade.
- A unicidade de solicitacao_id não garante, isoladamente,
  a implementação completa da idempotência.
- O índice de similaridade não impede registros semelhantes.
- A normalização do nome externo utiliza lower e btrim,
  sem normalização completa de espaços internos ou acentos.
- A estrutura de cancelamento não verifica a ordem
  cronológica dos acontecimentos.
- As funções financeiras protegidas ainda não foram
  implementadas.
- O arquivo SQL consolidado ainda não foi validado
  mediante instalação em um novo banco.

## 13. Pendências funcionais

| Pendência | Situação |
|---|---|
| Registro inicial de configuração | Pendente |
| Definição da data oficial de início do controle | Pendente |
| Definição da data de início financeiro | Pendente |
| Validação das datas de recebimento | Pendente nas funções |
| Validação da precisão monetária original | Pendente nas funções |
| Validação do administrador nas operações de escrita | Pendente nas funções |
| Idempotência das solicitações | Pendente nas funções |
| Identificação e confirmação de lançamentos semelhantes | Pendente nas funções |
| Tratamento de concorrência | Pendente |
| Preservação dos dados originais da solicitação | Pendente |
| Correções financeiras | Pendente |
| Cancelamentos financeiros protegidos | Pendente |
| Auditoria automática das operações | Pendente |
| Geração de mensalidades | Pendente |
| Distribuição dos pagamentos | Pendente |
| Tratamento de pagamentos parciais e excedentes | Pendente |
| Relatórios e totais financeiros | Pendente |
| Integração com a aplicação | Pendente |

## 14. Histórico acumulado de QA

| Rodada de testes | Executados | Aprovados |
|---|---:|---:|
| Restauração do banco | 46 | 46 |
| Histórico de valores das mensalidades | 20 | 20 |
| Histórico de auditoria | 20 | 20 |
| Configurações financeiras | 7 | 7 |
| Lançamentos financeiros | 59 | 59 |
| **Total acumulado** | **152** | **152** |

As métricas representam os casos de teste documentados
nas respectivas rodadas de validação.

Não representam cobertura integral do sistema.

## 15. Documentos relacionados

- Estrutura SQL:
  ../../supabase/lancamentos_financeiros.sql

- Casos de teste:
  ../test-cases/casos-teste-lancamentos-financeiros.md

- Evidências de execução:
  ../evidence/lancamentos-financeiros/evidencias-execucao.md

- Evidência histórica das configurações financeiras:
  ../evidence/configuracoes-financeiro/evidencias-execucao.md

## 16. Conclusão

A rodada de testes da estrutura de lançamentos financeiros
foi encerrada com 59 casos de teste aprovados, correspondendo
a uma taxa de aprovação de 100% dentro do escopo avaliado.

Os resultados demonstraram o funcionamento das restrições
de integridade, dos relacionamentos e dos mecanismos de
segurança contemplados nos cenários executados.

A divergência identificada durante a verificação residual
foi investigada e esclarecida mediante análise das evidências
históricas, sem necessidade de alteração da estrutura atual.

A estrutura de armazenamento encontra-se aprovada para
a continuidade do desenvolvimento do módulo financeiro.

Essa aprovação não representa a conclusão do módulo,
nem sua liberação para utilização em produção.

As regras de negócio, as funções financeiras protegidas,
a auditoria automática e a integração com a aplicação
deverão ser implementadas e submetidas a novas rodadas
de testes.

Status da rodada: CONCLUÍDA.
Status da estrutura avaliada: APROVADA NO ESCOPO TESTADO.
