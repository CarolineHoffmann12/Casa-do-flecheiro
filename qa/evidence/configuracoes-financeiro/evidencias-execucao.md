# Evidências de Execução — Configurações do Controle Financeiro

## 1. Identificação

- Projeto: Casa do Flecheiro 2.0
- Etapa: 141.2
- Data: 08/12/2026
- Responsável: Caroline Hoffmann Ferreira
- Ambiente: Supabase — Casa-do-Flecheiro1
- Ferramenta: SQL Editor

## 2. Evidências estruturais

### 2.1 Inclusão do campo financeiro

Tabela: public.configuracoes

Características validadas:

| Propriedade | Resultado |
|---|---|
| Coluna | data_inicio_financeiro |
| Tipo | DATE |
| Aceita NULL | Sim |
| Valor padrão | NULL |

### 2.2 Validação da restrição

Restrição: configuracoes_data_financeiro_valida

Expressão lógica:

```sql
CHECK (
    data_inicio_financeiro IS NULL
    OR isfinite(data_inicio_financeiro)
)
```

Resultado: Restrição criada e validada.

## 3. Evidências dos casos de teste

### CT-CFG-001 — Data financeira nula

Resultado: PASS.

O teste foi aprovado mediante confirmação da execução.

Não foi preservada evidência visual ou saída textual
deste cenário.

### CT-CFG-002 — Data financeira válida

Resultado obtido:

| id | data_inicio_financeiro | data_valida |
|---|---|---|
| 1 | 2027-01-01 | true |

Status: PASS.

### CT-CFG-003 — Data infinita positiva

Retorno do PostgreSQL:

```text
Failed to run sql query: ERROR: 23514:
new row for relation "configuracoes" violates
check constraint "configuracoes_data_financeiro_valida"

DETAIL: Failing row contains
(1, 2026-12-01, 2026-12-08 17:41:59.565298+00, infinity).
```

Resultado: Valor infinito positivo rejeitado.

Status: PASS.

### CT-CFG-004 — Data infinita negativa

Retorno do PostgreSQL:

```text
Failed to run sql query: ERROR: 23514:
new row for relation "configuracoes" violates
check constraint "configuracoes_data_financeiro_valida"

DETAIL: Failing row contains
(1, 2026-12-01, 2026-12-08 17:42:31.193806+00, -infinity).
```

Resultado: Valor infinito negativo rejeitado.

Status: PASS.

### CT-CFG-005 — Independência das datas de controle

Resultado obtido:

| Campo | Valor |
|---|---|
| id | 1 |
| data_inicio_controle | 2026-12-01 |
| data_inicio_financeiro | 2027-02-01 |
| controle_preservado | true |
| financeiro_atualizado | true |

Resultado: A alteração da data financeira preservou
a data de início do controle de frequência.

Status: PASS.

### CT-CFG-006 — Bloqueio de alteração direta

Retorno do PostgreSQL:

```text
Failed to run sql query: ERROR: 42501:
permission denied for table configuracoes

HINT: Grant the required privileges to the current
role with:
GRANT UPDATE ON public.configuracoes TO authenticated;
```

Resultado: Alteração direta bloqueada.

A sugestão de concessão de privilégios não deve ser
executada, pois o bloqueio representa o comportamento
esperado de segurança.

Status: PASS.

### CT-CFG-007 — Verificação de dados residuais

Resultado obtido:

| Indicador | Quantidade |
|---|---:|
| configuracoes | 0 |
| financeiro_configurado | 0 |
| historico_acoes | 0 |
| valores_mensalidades | 0 |
| administradores | 1 |
| administradores_ativos | 1 |
| membros | 0 |
| encontros | 0 |
| frequencias | 0 |

Resultado: Ausência de registros temporários nas
tabelas verificadas e preservação do administrador ativo.

Status: PASS.

## 4. Consolidação das evidências

| Classificação | Quantidade |
|---|---:|
| Testes funcionais e de integridade | 5 |
| Testes de segurança | 1 |
| Verificação de dados residuais | 1 |
| Total de testes | 7 |
| Aprovados | 7 |
| Reprovados | 0 |

## 5. Observações técnicas

- As datas utilizadas durante os testes são fictícias.
- As operações temporárias utilizaram transações.
- A autenticação foi simulada pelo SQL Editor.
- Os erros 23514 e 42501 representam comportamentos
  esperados nos respectivos testes negativos.
- As evidências textuais foram organizadas a partir
  dos resultados apresentados durante a execução.
- O CT-CFG-001 não possui evidência visual preservada.
- A data oficial de início financeiro permanece
  indefinida.
- A integração com a aplicação deverá ser validada
  posteriormente.

## 6. Conclusão

As evidências registradas sustentam a aprovação
dos sete cenários executados nesta rodada, respeitando
as limitações documentadas.

Status final: APROVADO.
