# Evidências de Execução — Histórico de Valores das Mensalidades

## 1. Identificação

- Projeto: Casa do Flecheiro 2.0
- Módulo: Financeiro
- Componente: historico_valores_mensalidades
- Data: 03/12/2026
- Ferramenta: Supabase SQL Editor
- Ambiente: Casa-do-Flecheiro1

## 2. Objetivo

Documentar os resultados observados durante a execução
dos testes funcionais, de segurança e de integridade
da tabela de histórico de valores das mensalidades.

As evidências foram organizadas por identificador
de caso de teste.

Os identificadores UUID foram omitidos para evitar
a exposição desnecessária de informações internas.

## 3. Evidências dos testes funcionais

### CT-MENS-001 — Cadastro de valor válido

Resultado observado:

- Valor: 50.00
- Vigência: 2027-01-01
- ID gerado automaticamente.
- Administrador identificado.
- Data de criação preenchida.
- Campos de cancelamento: NULL.

Status: PASS.

### CT-MENS-002 — Cadastro de valor zero

Resultado observado:

    ERROR: 23514
    Constraint: mensalidade_valor_positivo

Valor utilizado: 0.00.

Status: PASS.

### CT-MENS-003 — Cadastro de valor negativo

Resultado observado:

    ERROR: 23514
    Constraint: mensalidade_valor_positivo

Valor utilizado: -50.00.

Status: PASS.

### CT-MENS-004 — Cadastro de valor NaN

Resultado observado:

    ERROR: 23514
    Constraint: mensalidade_valor_positivo

Valor utilizado: NaN.

Status: PASS.

### CT-MENS-005 — Vigência inválida

Resultado observado:

    ERROR: 23514
    Constraint: mensalidade_vigencia_primeiro_dia

Data utilizada: 2027-01-15.

Status: PASS.

### CT-MENS-006 — Vigência infinita

Resultado observado:

    ERROR: 23514
    Constraint: mensalidade_vigencia_primeiro_dia

Data utilizada: infinity.

Status: PASS.

### CT-MENS-007 — Vigência duplicada

Resultado observado:

    ERROR: 23505
    duplicate key value violates unique constraint
    "idx_mensalidade_vigencia_unica"

Vigência duplicada: 2027-01-01.

Status: PASS.

### CT-MENS-008 — Administrador inexistente

Resultado observado:

    ERROR: 23503
    Constraint:
    historico_valores_mensalidades_administrador_id_fkey

O identificador informado não estava presente
na tabela administradores.

Status: PASS.

### CT-MENS-009 — Cancelamento incompleto

Resultado observado:

    ERROR: 23514
    Constraint: mensalidade_cancelamento_consistente

A data de cancelamento foi informada sem o
administrador responsável e sem a justificativa.

Status: PASS.

### CT-MENS-010 — Justificativa vazia

Resultado observado:

    ERROR: 23514
    Constraint: mensalidade_cancelamento_consistente

A justificativa continha apenas três espaços.

Status: PASS.

### CT-MENS-011 — Cancelamento válido

Resultado observado:

- Valor: 50.00
- Vigência: 2027-01-01
- Data de cancelamento preenchida.
- Administrador responsável identificado.
- Motivo: Cancelamento para teste funcional.

Status: PASS.

### CT-MENS-012 — Substituição de valor cancelado

Resultado observado:

| Valor | Vigência | Situação |
|---|---|---|
| 50.00 | 2027-01-01 | Cancelado |
| 60.00 | 2027-01-01 | Ativo |

O registro anterior foi preservado com a
justificativa de cancelamento.

Status: PASS.

## 4. Evidências dos testes de segurança

### CT-MENS-013 — Administrador autorizado

Resultado observado:

| Indicador | Resultado |
|---|---|
| administrador_autorizado | true |
| registros_visiveis | 1 |
| valor_mensalidade | 50.00 |

Status: PASS.

### CT-MENS-014 — Usuário não autorizado

Resultado observado:

| Indicador | Resultado |
|---|---|
| administrador_autorizado | false |
| registros_visiveis | 0 |
| valor_mensalidade | NULL |

Status: PASS.

### CT-MENS-015 — Administrador inativo

Resultado observado:

| Indicador | Resultado |
|---|---|
| administrador_autorizado | false |
| registros_visiveis | 0 |
| valor_mensalidade | NULL |

Status: PASS.

### CT-MENS-016 — Inserção direta

Resultado observado:

    ERROR: 42501
    permission denied for table
    historico_valores_mensalidades

Operação bloqueada: INSERT.

Status: PASS.

### CT-MENS-017 — Atualização direta

Resultado observado:

    ERROR: 42501
    permission denied for table
    historico_valores_mensalidades

Operação bloqueada: UPDATE.

Status: PASS.

### CT-MENS-018 — Exclusão direta

Resultado observado:

    ERROR: 42501
    permission denied for table
    historico_valores_mensalidades

Operação bloqueada: DELETE.

Status: PASS.

### CT-MENS-019 — Consulta anônima

Resultado observado:

    ERROR: 42501
    permission denied for table
    historico_valores_mensalidades

Operação bloqueada: SELECT.
Role utilizada: anon.

Status: PASS.

## 5. Evidências da verificação final

### CT-MENS-020 — Dados residuais

Resultado observado:

| Indicador | Quantidade |
|---|---:|
| valores_mensalidades | 0 |
| historico_acoes | 0 |
| administradores | 1 |
| administradores_ativos | 1 |
| membros | 0 |
| encontros | 0 |
| frequencias | 0 |

Status: PASS.

## 6. Resumo

- Evidências documentadas: 20.
- Casos aprovados: 20.
- Casos reprovados: 0.
- Taxa de aprovação: 100%.

## 7. Observações

As evidências apresentadas consistem em transcrições
resumidas dos resultados observados durante a execução.

Não correspondem a logs integrais ou capturas de tela.

Os valores monetários e as datas utilizados nos
cenários foram dados de teste, sem efeito definitivo
sobre o controle financeiro da Casa.

Os erros registrados nos cenários negativos
correspondem ao comportamento esperado.

## 8. Documentação relacionada

- [Casos de teste](../../test-cases/casos-teste-historico-valores-mensalidades.md)
- [Relatório de execução](../../test-execution/relatorio-execucao-historico-valores-mensalidades.md)
- [Estrutura SQL](../../../supabase/historico_valores_mensalidades.sql)
