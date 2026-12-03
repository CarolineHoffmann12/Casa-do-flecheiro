# Casos de Teste — Histórico de Valores das Mensalidades

## 1. Identificação

- Projeto: Casa do Flecheiro 2.0
- Módulo: Financeiro
- Componente: historico_valores_mensalidades
- Banco de dados: PostgreSQL
- Plataforma: Supabase
- Ambiente: Casa-do-Flecheiro1
- Data de execução: 03/12/2026
- Metodologia: Testes manuais de banco de dados
- Ferramenta: Supabase SQL Editor

## 2. Objetivo

Validar a integridade, a consistência e a segurança dos
registros relacionados ao histórico de valores das
mensalidades, garantindo o cumprimento das restrições
implementadas no banco de dados.

## 3. Escopo

- Integridade dos dados financeiros.
- Validação de valores monetários.
- Validação das datas de vigência.
- Integridade referencial.
- Consistência dos cancelamentos.
- Preservação do histórico.
- Controle de acesso.
- Row Level Security (RLS).
- Verificação dos dados residuais.

## 4. Casos de teste funcionais

| ID | Cenário | Resultado esperado | Status |
|---|---|---|---|
| CT-MENS-001 | Cadastro de valor válido | Registro criado | PASS |
| CT-MENS-002 | Cadastro de valor zero | Erro 23514 | PASS |
| CT-MENS-003 | Cadastro de valor negativo | Erro 23514 | PASS |
| CT-MENS-004 | Cadastro de valor NaN | Erro 23514 | PASS |
| CT-MENS-005 | Vigência fora do primeiro dia do mês | Erro 23514 | PASS |
| CT-MENS-006 | Vigência infinita positiva | Erro 23514 | PASS |
| CT-MENS-007 | Vigência duplicada | Erro 23505 | PASS |
| CT-MENS-008 | Administrador inexistente | Erro 23503 | PASS |
| CT-MENS-009 | Cancelamento incompleto | Erro 23514 | PASS |
| CT-MENS-010 | Justificativa contendo apenas espaços | Erro 23514 | PASS |
| CT-MENS-011 | Cancelamento válido | Registro cancelado e preservado | PASS |
| CT-MENS-012 | Substituição de valor cancelado | Histórico preservado e novo registro criado | PASS |

## 5. Casos de teste de segurança

| ID | Cenário | Resultado esperado | Status |
|---|---|---|---|
| CT-MENS-013 | Consulta por administrador ativo | Acesso permitido | PASS |
| CT-MENS-014 | Consulta por usuário não autorizado | Nenhum registro visível | PASS |
| CT-MENS-015 | Consulta por administrador inativo | Nenhum registro visível | PASS |
| CT-MENS-016 | Inserção direta por administrador | Erro 42501 | PASS |
| CT-MENS-017 | Atualização direta por administrador | Erro 42501 | PASS |
| CT-MENS-018 | Exclusão direta por administrador | Erro 42501 | PASS |
| CT-MENS-019 | Consulta por usuário anônimo | Erro 42501 | PASS |

## 6. Verificação dos dados residuais

| ID | Cenário | Resultado esperado | Status |
|---|---|---|---|
| CT-MENS-020 | Verificação após execução dos testes | Ausência de registros temporários e administrador ativo | PASS |

## 7. Técnicas de teste aplicadas

- Testes positivos.
- Testes negativos.
- Testes de condições especiais.
- Testes de integridade referencial.
- Testes de restrições de banco de dados.
- Testes de controle de acesso.
- Testes de segurança em nível de linha.
- Isolamento de dados por transações e ROLLBACK.

## 8. Resumo dos resultados

| Indicador | Resultado |
|---|---:|
| Testes funcionais | 12 |
| Testes de segurança | 7 |
| Verificação de dados residuais | 1 |
| Total de testes executados | 20 |
| Testes aprovados | 20 |
| Testes reprovados | 0 |
| Taxa de aprovação | 100% |

## 9. Limitações e testes futuros

Os resultados correspondem exclusivamente aos cenários
executados nesta rodada de testes.

As validações funcionais foram realizadas diretamente no
banco de dados com acesso privilegiado. Os testes de
segurança utilizaram a simulação de identidades e roles
do PostgreSQL.

Permanecem pendentes:

- Testes das funções administrativas.
- Validação de reajustes retroativos.
- Testes de concorrência.
- Testes de auditoria automática.
- Testes de integração com a aplicação.
- Testes de autenticação real.
- Testes de interface.
- Testes de regressão do módulo financeiro.

## 10. Conclusão

A tabela apresentou comportamento compatível com os
resultados esperados nos 20 cenários executados.

As restrições de integridade e as permissões de acesso
avaliadas funcionaram corretamente, sem identificação
de defeitos nos cenários testados.

A verificação final confirmou a ausência de registros
temporários nas tabelas consultadas e a preservação
do administrador ativo.
