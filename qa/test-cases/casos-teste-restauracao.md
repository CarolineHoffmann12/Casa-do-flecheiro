# Casos de Teste — Restauração do Banco de Dados

## 1. Identificação

- Projeto: Casa do Flecheiro 2.0
- Responsável: Caroline Hoffmann Ferreira
- Ambiente: Casa-do-Flecheiro-Teste
- Data de execução: 03/12/2026
- Tipo de execução: Manual
- Ferramenta: Supabase SQL Editor
- Banco de dados: PostgreSQL

## 2. Legenda

- PASS: resultado obtido corresponde ao esperado.
- FAIL: resultado obtido diverge do esperado.
- BLOCKED: execução impedida por uma dependência.
- NOT RUN: teste ainda não executado.

## 3. Validação estrutural e restauração

| ID | Cenário | Resultado esperado | Resultado obtido | Status |
|---|---|---|---|---|
| CT-REST-001 | Verificar conflitos no ambiente | Ausência de funções conflitantes | Apenas rls_auto_enable presente | PASS |
| CT-REST-002 | Verificar gatilho de segurança | ensure_rls habilitado | Gatilho habilitado | PASS |
| CT-REST-003 | Executar restauração SQL | Execução sem erros | Restauração concluída | PASS |
| CT-REST-004 | Comparar quantidade de objetos | Estruturas equivalentes | 9 tabelas, 57 colunas, 4 funções, 14 políticas, 16 índices e 33 restrições | PASS |
| CT-REST-005 | Verificar segurança das tabelas | RLS habilitado e acessos indevidos bloqueados | Configurações preservadas | PASS |
| CT-REST-006 | Verificar permissões das funções | Permissões equivalentes ao banco original | Permissões preservadas | PASS |

### Validações estruturais complementares

Os casos CT-REST-007 a CT-REST-015 contemplaram:

- Permissões gerais e específicas.
- Comparação das definições das funções.
- Comparação das políticas de segurança.
- Comparação das restrições.
- Comparação dos índices.
- Comparação das colunas.
- Validação do gatilho de histórico de situação.
- Verificação da ausência de registros iniciais.

Resultado consolidado: 9 casos aprovados.

## 4. Controle de acesso

| ID | Cenário | Resultado esperado | Resultado obtido | Status |
|---|---|---|---|---|
| CT-REST-016 | Validar administrador ativo | Retornar TRUE | TRUE | PASS |
| CT-REST-017 | Validar usuário não autorizado | Retornar FALSE | FALSE | PASS |
| CT-REST-018 | Validar administrador inativo | Retornar FALSE | FALSE | PASS |
| CT-REST-019 | Consultar categorias como administrador | Retornar 6 categorias | 6 categorias | PASS |
| CT-REST-020 | Consultar categorias sem autorização | Nenhum registro disponível | 0 registros | PASS |

## 5. Cadastro e histórico de membros

| ID | Cenário | Resultado esperado | Resultado obtido | Status |
|---|---|---|---|---|
| CT-REST-021 | Cadastrar membro | Cadastro realizado corretamente | Membro cadastrado | PASS |
| CT-REST-022 | Verificar histórico inicial | Registrar situação ativa | Histórico criado | PASS |
| CT-REST-023 | Inativar membro | Registrar alteração de situação | Histórico ativo e inativo | PASS |
| CT-REST-024 | Reativar membro | Preservar histórico anterior | Histórico ativo, inativo e ativo | PASS |
| CT-REST-025 | Alterar telefone | Não gerar histórico de situação | Histórico permaneceu inalterado | PASS |
| CT-REST-026 | Cadastrar membro sem autorização | Bloquear inserção | Erro 42501 | PASS |
| CT-REST-027 | Consultar membros sem autorização | Não retornar registros | 0 registros | PASS |
| CT-REST-028 | Alterar membro sem autorização | Impedir atualização | 0 registros alterados | PASS |
| CT-REST-029 | Excluir membro diretamente | Bloquear exclusão | Erro 42501 | PASS |

## 6. Frequência coletiva

| ID | Cenário | Resultado esperado | Resultado obtido | Status |
|---|---|---|---|---|
| CT-REST-030 | Consultar membros elegíveis | Retornar somente membros elegíveis | 2 membros ativos | PASS |
| CT-REST-031 | Registrar chamada coletiva | 1 encontro, 3 frequências, 2 presentes e 1 ausente | Conforme esperado | PASS |
| CT-REST-032 | Registrar chamada sem presentes | 1 encontro e 3 ausentes | Conforme esperado | PASS |
| CT-REST-033 | Registrar presença de membro inativo | Bloquear operação | Erro P0001: membro não elegível | PASS |
| CT-REST-034 | Informar membros duplicados | Bloquear operação | Erro P0001: membros duplicados | PASS |
| CT-REST-035 | Reenviar solicitação idêntica | Não duplicar encontro ou frequências | Mesmo encontro e 2 frequências | PASS |
| CT-REST-036 | Reutilizar solicitação com dados diferentes | Bloquear operação | Erro P0001: solicitação já utilizada | PASS |
| CT-REST-037 | Confirmar chamada com lista desatualizada | Solicitar atualização da lista | Erro P0001: lista alterada | PASS |
| CT-REST-038 | Consultar elegibilidade em data futura | Bloquear operação | Erro P0001: frequência futura | PASS |
| CT-REST-039 | Registrar chamada em data futura | Bloquear operação | Erro P0001: frequência futura | PASS |
| CT-REST-040 | Registrar encontro anterior ao início do controle | Bloquear operação | Erro P0001: encontro anterior ao início do controle | PASS |
| CT-REST-041 | Utilizar categoria inexistente | Bloquear operação | Erro P0001: categoria inválida ou inativa | PASS |
| CT-REST-042 | Utilizar categoria inativa | Bloquear operação | Erro P0001: categoria inválida ou inativa | PASS |
| CT-REST-043 | Registrar chamada sem autorização | Bloquear execução da função | Erro 42501: acesso não autorizado | PASS |
| CT-REST-044 | Inserir encontro diretamente | Bloquear inserção | Erro 42501: permission denied | PASS |
| CT-REST-045 | Inserir frequência diretamente | Bloquear inserção | Erro 42501: permission denied | PASS |

## 7. Integridade após execução

| ID | Cenário | Resultado esperado | Resultado obtido | Status |
|---|---|---|---|---|
| CT-REST-046 | Verificar dados residuais | Ausência de registros temporários e preservação das configurações | Conforme esperado | PASS |

### Resultado da verificação final

| Tabela ou condição | Esperado | Obtido |
|---|---:|---:|
| Membros | 0 | 0 |
| Histórico de situação | 0 | 0 |
| Obrigações | 0 | 0 |
| Encontros | 0 | 0 |
| Frequências | 0 | 0 |
| Histórico de ações | 0 | 0 |
| Categorias | 6 | 6 |
| Categorias ativas | 6 | 6 |
| Administradores | 1 | 1 |
| Administradores ativos | 1 | 1 |
| Configurações | 1 | 1 |

## 8. Resultado consolidado

| Indicador | Resultado |
|---|---:|
| Casos executados | 46 |
| Casos aprovados | 46 |
| Casos reprovados | 0 |
| Taxa de aprovação | 100% |

## 9. Observações

Os testes foram realizados em um ambiente independente,
utilizando dados fictícios e sessões simuladas.

Os erros apresentados nos cenários negativos representam
comportamentos esperados do sistema.

A documentação foi consolidada após a execução dos testes.

Os casos CT-REST-007 a CT-REST-015 foram registrados de forma
agrupada, pois o detalhamento individual precisa ser recuperado
dos registros originais de execução.

Este documento constitui um catálogo resumido dos casos
executados. Os procedimentos SQL, pré-condições específicas,
prioridades individuais e evidências deverão ser complementados
conforme os registros disponíveis.

A aprovação dos 46 casos não representa uma validação
integral do sistema. Testes complementares de integração,
concorrência, desempenho e auditoria permanecem necessários.
