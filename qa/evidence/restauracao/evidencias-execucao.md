# Evidências de Execução — Restauração do Banco de Dados

## 1. Identificação

- Projeto: Casa do Flecheiro 2.0
- Ambiente: Casa-do-Flecheiro-Teste
- Data: 03/12/2026
- Ferramenta: Supabase SQL Editor
- Responsável: Caroline Hoffmann Ferreira

## 2. Evidências textuais

Os registros abaixo correspondem aos resultados originais
retornados pelo SQL Editor durante a execução dos testes.

### CT-REST-041 — Categoria inexistente

**Resultado esperado:** bloqueio do registro da chamada.

**Resultado obtido:**

```text
ERROR: P0001: Categoria invalida ou inativa
CONTEXT: PL/pgSQL function public.registrar_chamada(uuid,date,text,uuid[],uuid,uuid[]) line 109 at RAISE
```

**Status:** PASS

### CT-REST-042 — Categoria inativa

**Resultado esperado:** bloqueio do registro da chamada.

**Resultado obtido:**

```text
ERROR: P0001: Categoria invalida ou inativa
CONTEXT: PL/pgSQL function public.registrar_chamada(uuid,date,text,uuid[],uuid,uuid[]) line 109 at RAISE
```

**Status:** PASS

### CT-REST-043 — Usuário não autorizado

**Resultado esperado:** bloqueio da execução da função.

**Resultado obtido:**

```text
ERROR: 42501: Acesso nao autorizado
CONTEXT: PL/pgSQL function public.registrar_chamada(uuid,date,text,uuid[],uuid,uuid[]) line 11 at RAISE
```

**Status:** PASS

### CT-REST-044 — Inserção direta de encontro

**Resultado esperado:** permissão de inserção negada.

**Resultado obtido:**

```text
ERROR: 42501: permission denied for table encontros
HINT: Grant the required privileges to the current role with: GRANT INSERT ON public.encontros TO authenticated;
```

**Status:** PASS

**Observação:** a sugestão de concessão de privilégios
não deve ser aplicada, pois o bloqueio é intencional.

### CT-REST-045 — Inserção direta de frequência

**Resultado esperado:** permissão de inserção negada.

**Resultado obtido:**

```text
ERROR: 42501: permission denied for table frequencias
HINT: Grant the required privileges to the current role with: GRANT INSERT ON public.frequencias TO authenticated;
```

**Status:** PASS

**Observação:** a sugestão de concessão de privilégios
não deve ser aplicada, pois o bloqueio é intencional.

### CT-REST-046 — Integridade após execução

**Resultado esperado:** ausência de registros temporários
e preservação das configurações iniciais.

**Resultado obtido:**

```csv
membros,historico_situacao,obrigacoes,encontros,frequencias,historico_acoes,categorias,categorias_ativas,administradores,administradores_ativos,configuracoes
0,0,0,0,0,0,6,6,1,1,1
```

**Status:** PASS

## 3. Controle de evidências

| Caso de teste | Tipo de evidência | Status |
|---|---|---|
| CT-REST-041 | Retorno SQL | PASS |
| CT-REST-042 | Retorno SQL | PASS |
| CT-REST-043 | Retorno SQL | PASS |
| CT-REST-044 | Retorno SQL | PASS |
| CT-REST-045 | Retorno SQL | PASS |
| CT-REST-046 | Resultado CSV | PASS |

## 4. Observações

As evidências foram transcritas dos resultados originais
registrados durante a execução dos testes.

Os erros apresentados representam comportamentos
esperados nos respectivos cenários negativos.

Este documento reúne seis evidências textuais.
As evidências dos demais casos poderão ser acrescentadas
conforme a recuperação dos registros originais.

## 5. Documentos relacionados

- [Casos de teste](../../test-cases/casos-teste-restauracao.md)
- [Relatório de execução](../../test-execution/relatorio-execucao-restauracao.md)
