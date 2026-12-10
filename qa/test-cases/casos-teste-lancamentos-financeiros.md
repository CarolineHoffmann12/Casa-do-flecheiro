
# Casos de Teste — Lançamentos Financeiros

## 1. Identificação

- Projeto: Casa do Flecheiro 2.0
- Módulo: Financeiro
- Responsável: Caroline Hoffmann Ferreira
- Data de execução: 10/12/2026
- Ambiente: Supabase / PostgreSQL
- Ferramenta: Supabase SQL Editor
- Tabela avaliada: public.lancamentos_financeiros
- Total de casos de teste: 59

## 2. Objetivo

Validar a integridade, a consistência e a segurança da estrutura
de armazenamento dos lançamentos financeiros, verificando o
comportamento das restrições, dos relacionamentos, das permissões
de acesso e das políticas de Row Level Security (RLS).

## 3. Escopo

Os testes contemplam:

- Inserção de lançamentos financeiros válidos.
- Validação das categorias financeiras.
- Validação dos valores monetários.
- Validação das datas de recebimento.
- Identificação da origem dos lançamentos.
- Vinculação das mensalidades aos membros.
- Validação de nomes externos e descrições.
- Consistência dos dados de cancelamento.
- Integridade referencial.
- Proteção contra exclusões de registros relacionados.
- Identificação e unicidade das solicitações.
- Validação da estrutura dos dados JSONB.
- Segurança, permissões e políticas RLS.
- Verificação da integridade residual do banco.

## 4. Pré-condições

- Tabela public.lancamentos_financeiros criada.
- Restrições de integridade implementadas.
- Índices financeiros criados.
- Row Level Security habilitada.
- Política de consulta para administradores implementada.
- Existência de pelo menos um administrador ativo.
- Função public.eh_administrador() disponível.
- Tabelas relacionadas disponíveis.
- Ambiente sem lançamentos financeiros permanentes.

## 5. Estratégia de execução

Os testes foram realizados diretamente no banco de dados,
utilizando comandos SQL.

As operações temporárias foram executadas em transações
com BEGIN e ROLLBACK, evitando a persistência dos registros
utilizados durante os testes.

Foram aplicadas as seguintes técnicas:

- Testes positivos.
- Testes negativos.
- Particionamento de equivalência.
- Análise de valores-limite.
- Testes de integridade referencial.
- Testes de autorização.
- Inspeção estrutural.
- Verificação de dados residuais.

## 6. Casos de teste

### 6.1 Inserções válidas

| ID | Cenário | Dados de entrada | Resultado esperado |
|---|---|---|---|
| CT-FIN-001 | Doação anônima | Valor 100.00, sem identificação da origem | Inserção aceita |
| CT-FIN-002 | Doação externa | Valor 150.00 e nome externo válido | Inserção aceita |
| CT-FIN-003 | Doação de membro | Valor 200.00 e membro existente | Inserção aceita |
| CT-FIN-004 | Outras entradas | Valor 350.00 e descrição válida | Inserção aceita |
| CT-FIN-005 | Mensalidade | Valor 50.00 e membro existente | Inserção aceita |

### 6.2 Validação da categoria

| ID | Cenário | Dados de entrada | Resultado esperado |
|---|---|---|---|
| CT-FIN-006 | Categoria inválida | Categoria despesa | Erro 23514: financeiro_categoria_valida |

### 6.3 Validação dos valores monetários

| ID | Cenário | Dados de entrada | Resultado esperado |
|---|---|---|---|
| CT-FIN-007 | Valor zero | 0.00 | Erro 23514: financeiro_valor_positivo |
| CT-FIN-008 | Valor negativo | -50.00 | Erro 23514: financeiro_valor_positivo |
| CT-FIN-009 | Valor indefinido | NaN | Erro 23514: financeiro_valor_positivo |
| CT-FIN-010 | Valor infinito | Infinity | Erro 22003: numeric field overflow |
| CT-FIN-011 | Valor nulo | NULL | Erro 23502: NOT NULL |
| CT-FIN-012 | Valor superior ao limite | 100000000.00 | Erro 22003: numeric field overflow |
| CT-FIN-013 | Valor máximo permitido | 99999999.99 | Inserção aceita |
| CT-FIN-014 | Valor mínimo permitido | 0.01 | Inserção aceita |

### 6.4 Validação das datas

| ID | Cenário | Dados de entrada | Resultado esperado |
|---|---|---|---|
| CT-FIN-015 | Data infinita | infinity | Erro 23514: financeiro_data_valida |
| CT-FIN-016 | Data infinita negativa | -infinity | Erro 23514: financeiro_data_valida |
| CT-FIN-017 | Data nula | NULL | Erro 23502: NOT NULL |

### 6.5 Exclusividade da origem

| ID | Cenário | Dados de entrada | Resultado esperado |
|---|---|---|---|
| CT-FIN-018 | Dupla identificação da origem | Membro existente e nome externo | Erro 23514: financeiro_origem_exclusiva |

### 6.6 Identificação das mensalidades

| ID | Cenário | Dados de entrada | Resultado esperado |
|---|---|---|---|
| CT-FIN-019 | Mensalidade sem membro | membro_id NULL | Erro 23514: financeiro_mensalidade_membro |
| CT-FIN-020 | Mensalidade de pessoa externa | Nome externo sem membro | Erro 23514: financeiro_mensalidade_membro |

### 6.7 Validação do nome externo

| ID | Cenário | Dados de entrada | Resultado esperado |
|---|---|---|---|
| CT-FIN-021 | Nome externo vazio | String vazia | Erro 23514: financeiro_nome_externo_valido |
| CT-FIN-022 | Nome externo com espaços | Três espaços em branco | Erro 23514: financeiro_nome_externo_valido |
| CT-FIN-023 | Nome externo com tabulações | Duas tabulações | Erro 23514: financeiro_nome_externo_valido |

### 6.8 Validação da descrição

| ID | Cenário | Dados de entrada | Resultado esperado |
|---|---|---|---|
| CT-FIN-024 | Outras entradas sem descrição | Descrição NULL | Erro 23514: financeiro_descricao_obrigatoria |
| CT-FIN-025 | Descrição vazia | String vazia | Erro 23514: financeiro_descricao_valida |
| CT-FIN-026 | Descrição com espaços | Três espaços em branco | Erro 23514: financeiro_descricao_valida |
| CT-FIN-027 | Descrição com tabulações | Duas tabulações | Erro 23514: financeiro_descricao_valida |

### 6.9 Validação dos cancelamentos

| ID | Cenário | Dados de entrada | Resultado esperado |
|---|---|---|---|
| CT-FIN-028 | Cancelamento incompleto | Apenas data de cancelamento | Erro 23514: financeiro_cancelamento_consistente |
| CT-FIN-029 | Cancelamento sem motivo | Data e administrador válidos, motivo NULL | Erro 23514: financeiro_cancelamento_consistente |
| CT-FIN-030 | Cancelamento sem responsável | Data e motivo válidos, responsável NULL | Erro 23514: financeiro_cancelamento_consistente |
| CT-FIN-031 | Motivo vazio | String vazia | Erro 23514: financeiro_cancelamento_consistente |
| CT-FIN-032 | Motivo com espaços | Três espaços em branco | Erro 23514: financeiro_cancelamento_consistente |
| CT-FIN-033 | Motivo com tabulações | Duas tabulações | Erro 23514: financeiro_cancelamento_consistente |
| CT-FIN-034 | Data de cancelamento infinita | infinity | Erro 23514: financeiro_cancelamento_consistente |
| CT-FIN-035 | Cancelamento completo | Data finita, administrador existente e motivo válido | Operação aceita |

### 6.10 Integridade referencial

| ID | Cenário | Dados de entrada | Resultado esperado |
|---|---|---|---|
| CT-FIN-036 | Membro inexistente | UUID sem correspondência em membros | Erro 23503: lancamentos_financeiros_membro_id_fkey |
| CT-FIN-037 | Administrador inexistente | UUID sem correspondência em administradores | Erro 23503: lancamentos_financeiros_administrador_id_fkey |
| CT-FIN-038 | Responsável pelo cancelamento inexistente | UUID sem correspondência em administradores | Erro 23503: lancamentos_financeiros_cancelado_por_fkey |

### 6.11 Proteção contra exclusões

| ID | Cenário | Procedimento | Resultado esperado |
|---|---|---|---|
| CT-FIN-039 | Exclusão de membro relacionado | Excluir membro vinculado a lançamento financeiro | Erro 23503: lancamentos_financeiros_membro_id_fkey |
| CT-FIN-040 | Exclusão de administrador relacionado | Excluir administrador responsável pelo lançamento | Erro 23503: lancamentos_financeiros_administrador_id_fkey |
| CT-FIN-041 | Proteção do responsável pelo cancelamento | Inspecionar a definição da chave estrangeira cancelado_por | ON DELETE RESTRICT e restrição validada |

Observação: o CT-FIN-041 corresponde a uma validação
estrutural, não a uma tentativa funcional de exclusão.

### 6.12 Validação das solicitações

| ID | Cenário | Dados de entrada | Resultado esperado |
|---|---|---|---|
| CT-FIN-042 | Identificador duplicado | Dois lançamentos com o mesmo solicitacao_id | Erro 23505: lancamentos_financeiros_solicitacao_id_key |
| CT-FIN-043 | Identificador nulo | solicitacao_id NULL | Erro 23502: NOT NULL |
| CT-FIN-044 | Lançamentos semelhantes | Mesmos dados financeiros e identificadores distintos | Duas inserções aceitas |

### 6.13 Validação dos dados JSONB

| ID | Cenário | Dados de entrada | Resultado esperado |
|---|---|---|---|
| CT-FIN-045 | Dados SQL nulos | NULL | Erro 23502: NOT NULL |
| CT-FIN-046 | Valor JSON nulo | null | Erro 23514: financeiro_solicitacao_valida |
| CT-FIN-047 | Array JSON | ["CT-FIN-047"] | Erro 23514: financeiro_solicitacao_valida |
| CT-FIN-048 | String JSON | "CT-FIN-048" | Erro 23514: financeiro_solicitacao_valida |
| CT-FIN-049 | Número JSON | 123 | Erro 23514: financeiro_solicitacao_valida |
| CT-FIN-050 | Booleano JSON | true | Erro 23514: financeiro_solicitacao_valida |
| CT-FIN-051 | Objeto JSON vazio | {} | Inserção aceita e tipo object |

### 6.14 Segurança e permissões

| ID | Cenário | Perfil utilizado | Resultado esperado |
|---|---|---|---|
| CT-FIN-052 | Consulta por administrador ativo | authenticated, administrador ativo | Autorização true e um registro visível |
| CT-FIN-053 | Consulta por usuário não administrador | authenticated, UUID fictício | Autorização false e zero registros visíveis |
| CT-FIN-054 | Consulta por administrador inativo | authenticated, administrador temporariamente inativo | Autorização false e zero registros visíveis |
| CT-FIN-055 | Inserção direta | authenticated | Erro 42501: permission denied |
| CT-FIN-056 | Atualização direta | authenticated | Erro 42501: permission denied |
| CT-FIN-057 | Exclusão direta | authenticated | Erro 42501: permission denied |
| CT-FIN-058 | Consulta anônima | anon | Erro 42501: permission denied |

### 6.15 Integridade residual

| ID | Cenário | Procedimento | Resultado esperado |
|---|---|---|---|
| CT-FIN-059 | Verificação de dados residuais | Consultar a quantidade de registros nas tabelas relacionadas | Preservação do estado inicial documentado e ausência de registros temporários |

#### Resultado esperado revisado do CT-FIN-059

| Indicador | Quantidade esperada |
|---|---:|
| lancamentos_financeiros | 0 |
| historico_valores_mensalidades | 0 |
| historico_acoes | 0 |
| configuracoes | 0 |
| financeiro_configurado | 0 |
| administradores | 1 |
| administradores_ativos | 1 |
| membros | 0 |
| historico_situacao_membros | 0 |
| obrigacoes | 0 |
| encontros | 0 |
| frequencias | 0 |
| categorias_encontros | 6 |
| categorias_ativas | 6 |

A expectativa inicial previa um registro na tabela
configuracoes.

Durante a execução, foi identificada uma divergência
entre o resultado esperado e o resultado obtido.

A investigação confirmou que:

- A consulta foi executada com o perfil postgres.
- O perfil utilizado possui BYPASSRLS.
- A tabela configuracoes não possuía registros.
- A evidência histórica do CT-CFG-007 já registrava
  zero registros nessa tabela.

Dessa forma, a expectativa foi revisada com base no
estado anterior documentado.

A ausência da configuração permanece como uma
pendência funcional para a implantação do sistema.

Não foi identificada evidência de perda dessa configuração
durante a rodada atual de testes financeiros.

## 7. Critérios de aprovação

Um caso de teste será considerado aprovado quando:

- O resultado obtido corresponder ao resultado esperado.
- As operações válidas forem aceitas.
- As operações inválidas forem rejeitadas.
- As restrições esperadas forem acionadas.
- Os acessos não autorizados forem bloqueados.
- Os relacionamentos apresentarem a proteção prevista.
- O estado residual corresponder ao estado inicial documentado.

Os testes negativos são considerados aprovados quando
o banco rejeita corretamente a operação executada.

## 8. Distribuição dos casos de teste

| Grupo | Quantidade |
|---|---:|
| Inserções válidas | 5 |
| Categoria | 1 |
| Valores monetários | 8 |
| Datas | 3 |
| Exclusividade da origem | 1 |
| Identificação das mensalidades | 2 |
| Nome externo | 3 |
| Descrição | 4 |
| Cancelamentos | 8 |
| Integridade referencial | 3 |
| Proteção contra exclusões | 3 |
| Solicitações | 3 |
| Dados JSONB | 7 |
| Segurança e permissões | 7 |
| Integridade residual | 1 |
| **Total** | **59** |

## 9. Reexecução e complementação de evidências

O CT-FIN-007 foi reexecutado para complementar a evidência
original, que apresentava apenas o detalhamento do erro.

A reexecução confirmou:

- Código de erro: 23514.
- Restrição: financeiro_valor_positivo.
- Valor informado: 0.00.
- Rejeição da inserção.

A reexecução não representa um novo caso de teste e não
deve ser contabilizada novamente nas métricas de QA.

## 10. Limitações dos testes

Os testes realizados não representam cobertura integral
do módulo financeiro.

As seguintes limitações foram identificadas:

- A autenticação foi simulada diretamente no SQL Editor.
- Não foram realizados testes de autenticação real pela aplicação.
- O CT-FIN-041 foi validado por inspeção estrutural.
- A verificação residual foi baseada na quantidade de registros.
- Não foram realizados testes de desempenho dos índices.
- Não foram realizados testes de concorrência.
- A estrutura NUMERIC(10,2) pode arredondar valores antes
  da aplicação das restrições.
- A validação JSONB verifica o tipo do objeto, mas não
  seu conteúdo ou sua imutabilidade.
- A unicidade de solicitacao_id não representa, isoladamente,
  a implementação completa da idempotência.
- O índice de similaridade não impede lançamentos semelhantes.
- A consistência estrutural do cancelamento não valida
  sua ordem cronológica ou a autorização da operação.
- As funções financeiras protegidas ainda não foram implementadas.

## 11. Pendências para testes futuros

- Configuração inicial das datas oficiais de controle.
- Validação da data de início financeiro.
- Rejeição de datas futuras.
- Validação da precisão monetária antes do armazenamento.
- Validação de administradores ativos nas operações de escrita.
- Implementação e validação da idempotência.
- Identificação de lançamentos semelhantes.
- Confirmação de lançamentos semelhantes.
- Tratamento de solicitações concorrentes.
- Preservação dos dados originais das solicitações.
- Correção financeira mediante justificativa.
- Cancelamento financeiro mediante justificativa.
- Auditoria das operações financeiras.
- Geração e controle das mensalidades.
- Distribuição dos pagamentos.
- Tratamento de pagamentos parciais e excedentes.
- Exclusão de lançamentos cancelados dos totais financeiros.
- Testes de integração com a aplicação.
- Testes de autenticação real.
- Testes de interface e responsividade.
- Testes de regressão do módulo financeiro.

## 12. Documentos relacionados

- Estrutura SQL:
  ../../../supabase/lancamentos_financeiros.sql

- Relatório de execução:
  ../test-execution/relatorio-execucao-lancamentos-financeiros.md

- Evidências:
  ../evidence/lancamentos-financeiros/evidencias-execucao.md

- Evidências anteriores de configurações financeiras:
  ../evidence/configuracoes-financeiro/evidencias-execucao.md

## 13. Considerações finais

Os casos de teste documentados foram definidos para verificar
a estrutura de armazenamento dos lançamentos financeiros
do projeto Casa do Flecheiro 2.0.

A validação contempla a integridade dos dados, as restrições
estruturais, os relacionamentos e os mecanismos de segurança
implementados no banco de dados.

As regras de negócio que dependem de funções financeiras
protegidas deverão ser contempladas em novas rodadas de testes,
conforme a evolução do módulo.
