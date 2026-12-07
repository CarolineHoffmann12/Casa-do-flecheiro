
# Evidências de Execução — Histórico de Ações

## 1. Identificação

- Projeto: Casa do Flecheiro 2.0
- Módulo: Auditoria e rastreabilidade
- Tabela: public.historico_acoes
- Responsável: Caroline Hoffmann Ferreira
- Data de execução: 07/12/2026
- Ambiente: Supabase / PostgreSQL
- Ferramenta: Supabase SQL Editor

## 2. Objetivo

Registrar as evidências dos resultados obtidos durante a execução
dos testes funcionais, de segurança e de integridade da tabela
historico_acoes.

As evidências foram organizadas de acordo com os identificadores
dos casos de teste, permitindo a rastreabilidade entre os cenários
executados e seus respectivos resultados.

## 3. Tratamento das evidências

As evidências apresentadas neste documento consistem em
transcrições parciais e resumos dos resultados efetivamente
obtidos durante a execução manual dos testes.

Identificadores UUID de administradores e registros foram
omitidos para preservar a privacidade e a segurança do ambiente.

Os valores financeiros e as situações cadastrais apresentados
correspondem exclusivamente a dados de teste.

## 4. Evidências dos testes funcionais

### CT-AUD-001 — Registro válido de criação

Resultado observado:

| Campo | Valor |
|---|---|
| id | UUID gerado |
| administrador_id | UUID válido |
| tabela_afetada | historico_valores_mensalidades |
| registro_id | UUID de teste |
| acao | criacao |
| dados_anteriores | NULL |
| dados_novos | {"valor":50,"vigencia_inicio":"2027-01-01"} |
| motivo | NULL |
| criado_em | 2026-12-07 12:19:23.330477+00 |

Status: PASS.

### CT-AUD-002 — Registro válido de atualização

Resultado observado:

| Campo | Valor |
|---|---|
| tabela_afetada | historico_valores_mensalidades |
| acao | atualizacao |
| dados_anteriores | {"valor":50,"vigencia_inicio":"2027-01-01"} |
| dados_novos | {"valor":60,"vigencia_inicio":"2027-01-01"} |
| motivo | Reajuste para teste funcional |
| criado_em | 2026-12-07 12:19:52.628563+00 |

Status: PASS.

### CT-AUD-003 — Registro válido de cancelamento

Resultado observado:

| Campo | Valor |
|---|---|
| tabela_afetada | historico_valores_mensalidades |
| acao | cancelamento |
| dados_anteriores | {"valor":50,"cancelado_em":null} |
| dados_novos | {"valor":50,"cancelado_em":"2026-12-07T12:20:18.384237+00:00"} |
| motivo | Cancelamento para teste funcional |
| criado_em | 2026-12-07 12:20:18.384237+00 |

Status: PASS.

### CT-AUD-004 — Cancelamento sem justificativa

Entrada testada: NULL.

Retorno observado:

```text
ERROR: 23514: new row for relation "historico_acoes"
violates check constraint "historico_motivo_obrigatorio"
```

Status: PASS.

### CT-AUD-005 — Cancelamento com justificativa vazia

Entrada testada: string vazia.

Retorno observado:

```text
ERROR: 23514: new row for relation "historico_acoes"
violates check constraint "historico_motivo_obrigatorio"
```

Status: PASS.

### CT-AUD-006 — Cancelamento com justificativa contendo espaços

Entrada testada: três espaços comuns.

Retorno observado:

```text
ERROR: 23514: new row for relation "historico_acoes"
violates check constraint "historico_motivo_obrigatorio"
```

Status: PASS.

### CT-AUD-007 — Registro com tipo de ação inválido

Entrada testada: exclusao.

Retorno observado:

```text
ERROR: 23514: new row for relation "historico_acoes"
violates check constraint "historico_acoes_acao_check"
```

Status: PASS.

### CT-AUD-008 — Registro com nome da tabela vazio

Entrada testada: string vazia.

Retorno observado:

```text
ERROR: 23514: new row for relation "historico_acoes"
violates check constraint "historico_acoes_tabela_afetada_check"
```

Status: PASS.

### CT-AUD-009 — Registro com nome da tabela contendo espaços

Entrada testada: três espaços comuns.

Retorno observado:

```text
ERROR: 23514: new row for relation "historico_acoes"
violates check constraint "historico_acoes_tabela_afetada_check"
```

Status: PASS.

### CT-AUD-010 — Registro com administrador inexistente

Entrada testada: UUID fictício não cadastrado.

Retorno observado:

```text
ERROR: 23503: insert or update on table "historico_acoes"
violates foreign key constraint
"historico_acoes_administrador_id_fkey"
```

Status: PASS.

### CT-AUD-011 — Registro válido de inativação

Resultado observado:

| Campo | Valor |
|---|---|
| tabela_afetada | membros |
| acao | inativacao |
| dados_anteriores | {"situacao":"ativo"} |
| dados_novos | {"situacao":"inativo"} |
| motivo | Inativacao para teste funcional |
| criado_em | 2026-12-07 12:23:47.544392+00 |

Status: PASS.

### CT-AUD-012 — Registro válido de reativação

Resultado observado:

| Campo | Valor |
|---|---|
| tabela_afetada | membros |
| acao | reativacao |
| dados_anteriores | {"situacao":"inativo"} |
| dados_novos | {"situacao":"ativo"} |
| motivo | Reativacao para teste funcional |
| criado_em | 2026-12-07 12:24:13.022089+00 |

Status: PASS.

## 5. Evidências dos testes de segurança

### CT-AUD-013 — Consulta por administrador ativo

Resultado observado:

| administrador_autorizado | registros_visiveis | acao_registrada |
|---|---:|---|
| true | 1 | criacao |

Status: PASS.

### CT-AUD-014 — Consulta por usuário não administrador

Resultado observado:

| administrador_autorizado | registros_visiveis | acao_registrada |
|---|---:|---|
| false | 0 | NULL |

Status: PASS.

### CT-AUD-015 — Consulta por administrador inativo

Resultado observado:

| administrador_autorizado | registros_visiveis | acao_registrada |
|---|---:|---|
| false | 0 | NULL |

Status: PASS.

### CT-AUD-016 — Inserção direta por administrador

Operação testada: INSERT.

Retorno observado:

```text
ERROR: 42501: permission denied for table historico_acoes
```

O Supabase sugeriu a concessão da permissão INSERT ao perfil
authenticated. Essa permissão não faz parte da configuração
de segurança prevista.

Status: PASS.

### CT-AUD-017 — Atualização direta por administrador

Operação testada: UPDATE.

Retorno observado:

```text
ERROR: 42501: permission denied for table historico_acoes
```

O Supabase sugeriu a concessão da permissão UPDATE ao perfil
authenticated. O bloqueio corresponde ao comportamento esperado.

Status: PASS.

### CT-AUD-018 — Exclusão direta por administrador

Operação testada: DELETE.

Retorno observado:

```text
ERROR: 42501: permission denied for table historico_acoes
```

O Supabase sugeriu a concessão da permissão DELETE ao perfil
authenticated. O bloqueio corresponde ao comportamento esperado.

Status: PASS.

### CT-AUD-019 — Consulta por usuário anônimo

Operação testada: SELECT.
Perfil utilizado: anon.

Retorno observado:

```text
ERROR: 42501: permission denied for table historico_acoes
```

O Supabase sugeriu a concessão da permissão SELECT ao perfil anon.
O bloqueio corresponde ao comportamento esperado.

Status: PASS.

## 6. Evidência da verificação de dados residuais

### CT-AUD-020 — Verificação pós-execução

Resultado observado:

| Indicador | Quantidade |
|---|---:|
| historico_acoes | 0 |
| valores_mensalidades | 0 |
| administradores | 1 |
| administradores_ativos | 1 |
| membros | 0 |
| encontros | 0 |
| frequencias | 0 |

O resultado confirma a ausência de registros temporários nas
tabelas verificadas e a preservação do administrador ativo.

Status: PASS.

## 7. Resumo das evidências

| Categoria | Cenários | Evidências documentadas | Aprovados |
|---|---:|---:|---:|
| Testes funcionais | 12 | 12 | 12 |
| Testes de segurança | 7 | 7 | 7 |
| Verificação de dados residuais | 1 | 1 | 1 |
| Total | 20 | 20 | 20 |

Taxa de aprovação dos cenários executados: 100%.

## 8. Limitações

- As evidências são transcrições parciais e resumos dos resultados,
  não arquivos integrais de log ou capturas de tela.
- Os identificadores UUID foram omitidos intencionalmente.
- A autenticação foi simulada diretamente pelo SQL Editor.
- Os registros foram inseridos manualmente para fins de teste.
- A geração automática da auditoria ainda não foi implementada.
- Os testes não contemplaram a integração com a aplicação.
- As validações adicionais de caracteres de espaçamento
  permanecem pendentes.
- Os resultados não representam cobertura integral do sistema.

## 9. Documentos relacionados

- [Casos de teste](../../test-cases/casos-teste-historico-acoes.md)
- [Relatório de execução](../../test-execution/relatorio-execucao-historico-acoes.md)
- [Documentação geral de QA](../../README.md)
- [Estrutura SQL da tabela](../../../supabase/historico_acoes.sql)
