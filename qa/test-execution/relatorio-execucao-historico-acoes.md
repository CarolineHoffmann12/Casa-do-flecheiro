
# Relatório de Execução de Testes — Histórico de Ações

## 1. Identificação

- Projeto: Casa do Flecheiro 2.0
- Módulo: Auditoria e rastreabilidade
- Tabela: public.historico_acoes
- Responsável pela execução: Caroline Hoffmann Ferreira
- Data de execução: 07/12/2026
- Ambiente: Supabase / PostgreSQL
- Ferramenta: Supabase SQL Editor
- Tipo de execução: Manual
- Status: Concluído

## 2. Objetivo

Apresentar os resultados obtidos durante a execução dos testes
funcionais, de segurança e de integridade da tabela historico_acoes,
responsável pelo armazenamento dos registros de auditoria do sistema.

A execução teve como finalidade verificar o comportamento das
restrições implementadas, a consistência dos registros e a
efetividade dos controles de acesso ao histórico de ações.

## 3. Ambiente de execução

Os testes foram realizados no ambiente Supabase, utilizando
o sistema gerenciador de banco de dados PostgreSQL.

A estrutura avaliada contempla:

- Identificadores únicos do tipo UUID.
- Chave primária.
- Chave estrangeira vinculada à tabela de administradores.
- Restrições CHECK.
- Armazenamento de informações em JSONB.
- Índices para otimização de consultas.
- Row Level Security (RLS).
- Controle de permissões por perfil de acesso.

## 4. Estratégia de execução

Foram utilizados comandos SQL para simular operações válidas,
inválidas e tentativas de acesso não autorizado.

A estratégia contemplou:

- Testes funcionais positivos.
- Testes funcionais negativos.
- Testes de integridade referencial.
- Testes de controle de acesso.
- Testes de permissões.
- Verificação de dados residuais.

As operações temporárias foram executadas dentro de transações,
utilizando BEGIN e ROLLBACK para evitar a persistência dos
registros utilizados durante os testes.

Nos testes de segurança, foram simulados os perfis authenticated
e anon, além da identidade de administradores ativos, inativos
e usuários sem autorização administrativa.

## 5. Resultados individuais

| ID | Cenário | Resultado obtido | Status |
|---|---|---|---|
| CT-AUD-001 | Registro válido de criação | Registro aceito | PASS |
| CT-AUD-002 | Registro válido de atualização | Registro aceito | PASS |
| CT-AUD-003 | Registro válido de cancelamento | Registro aceito | PASS |
| CT-AUD-004 | Cancelamento com motivo NULL | Erro 23514 | PASS |
| CT-AUD-005 | Cancelamento com motivo vazio | Erro 23514 | PASS |
| CT-AUD-006 | Cancelamento com motivo contendo espaços | Erro 23514 | PASS |
| CT-AUD-007 | Tipo de ação inválido | Erro 23514 | PASS |
| CT-AUD-008 | Nome da tabela vazio | Erro 23514 | PASS |
| CT-AUD-009 | Nome da tabela contendo espaços | Erro 23514 | PASS |
| CT-AUD-010 | Administrador inexistente | Erro 23503 | PASS |
| CT-AUD-011 | Registro válido de inativação | Registro aceito | PASS |
| CT-AUD-012 | Registro válido de reativação | Registro aceito | PASS |
| CT-AUD-013 | Consulta por administrador ativo | true, 1, criacao | PASS |
| CT-AUD-014 | Consulta por usuário não administrador | false, 0, NULL | PASS |
| CT-AUD-015 | Consulta por administrador inativo | false, 0, NULL | PASS |
| CT-AUD-016 | Inserção direta por administrador | Erro 42501 | PASS |
| CT-AUD-017 | Atualização direta por administrador | Erro 42501 | PASS |
| CT-AUD-018 | Exclusão direta por administrador | Erro 42501 | PASS |
| CT-AUD-019 | Consulta por usuário anônimo | Erro 42501 | PASS |
| CT-AUD-020 | Verificação de dados residuais | Conforme esperado | PASS |

## 6. Métricas de execução

| Indicador | Resultado |
|---|---:|
| Casos de teste previstos | 20 |
| Casos de teste executados | 20 |
| Casos de teste aprovados | 20 |
| Casos de teste reprovados | 0 |
| Casos de teste bloqueados | 0 |
| Casos de teste não executados nesta rodada | 0 |
| Taxa de execução | 100% |
| Taxa de aprovação | 100% |

### 6.1 Distribuição por categoria

| Categoria | Executados | Aprovados | Reprovados |
|---|---:|---:|---:|
| Testes funcionais e de integridade referencial | 12 | 12 | 0 |
| Testes de segurança | 7 | 7 | 0 |
| Verificação de dados residuais | 1 | 1 | 0 |
| Total | 20 | 20 | 0 |

## 7. Análise dos resultados

### 7.1 Validação funcional

Os testes funcionais demonstraram que a tabela historico_acoes
aceita registros correspondentes aos cinco tipos de ação
previstos em sua estrutura:

- Criacao.
- Atualizacao.
- Cancelamento.
- Inativacao.
- Reativacao.

Também foi confirmado o armazenamento dos estados anteriores
e posteriores às alterações por meio dos campos JSONB.

Os testes negativos demonstraram que as restrições avaliadas
impedem o armazenamento de tipos de ação inválidos, nomes de
tabelas vazios ou compostos apenas por espaços comuns e
cancelamentos sem justificativa válida nos cenários testados.

### 7.2 Integridade referencial

A chave estrangeira vinculada ao campo administrador_id
impediu corretamente a inserção de um registro associado
a um administrador inexistente.

O comportamento foi confirmado pelo retorno do código
SQLSTATE 23503, correspondente à violação de chave estrangeira.

### 7.3 Segurança e controle de acesso

Os testes de segurança demonstraram que:

- Administradores ativos conseguem consultar o histórico.
- Usuários sem privilégios administrativos não visualizam registros.
- Administradores inativos não visualizam registros.
- O perfil authenticated não possui permissão de inserção direta.
- O perfil authenticated não possui permissão de atualização direta.
- O perfil authenticated não possui permissão de exclusão direta.
- O perfil anon não possui permissão de consulta.

Os resultados confirmam a efetividade dos controles de acesso
nos cenários simulados durante esta rodada.

### 7.4 Tratamento dos erros esperados

Durante a execução dos testes negativos, foram identificados
os seguintes códigos SQLSTATE:

| Código | Significado |
|---|---|
| 23514 | Violação de restrição CHECK |
| 23503 | Violação de chave estrangeira |
| 42501 | Privilégio insuficiente |

Os erros apresentados corresponderam aos comportamentos
esperados e, portanto, não foram classificados como defeitos.

## 8. Verificação pós-execução

Após a conclusão dos testes, foi realizada uma consulta para
verificar a existência de registros residuais nas tabelas
relacionadas ao ambiente avaliado.

| Tabela ou indicador | Quantidade esperada | Quantidade obtida |
|---|---:|---:|
| historico_acoes | 0 | 0 |
| historico_valores_mensalidades | 0 | 0 |
| administradores | 1 | 1 |
| administradores ativos | 1 | 1 |
| membros | 0 | 0 |
| encontros | 0 | 0 |
| frequencias | 0 | 0 |

Os resultados confirmaram a ausência de registros temporários
nas tabelas verificadas e a preservação do administrador ativo.

## 9. Defeitos identificados

Nenhum defeito foi identificado nos 20 cenários executados
durante esta rodada de testes.

Os erros retornados pelo PostgreSQL durante os testes negativos
corresponderam às restrições e permissões esperadas.

A ausência de defeitos identificados não implica a inexistência
de falhas em cenários ainda não avaliados.

## 10. Indicadores acumulados do projeto

| Módulo ou etapa | Executados | Aprovados | Reprovados |
|---|---:|---:|---:|
| Restauração do banco de dados | 46 | 46 | 0 |
| Histórico de valores das mensalidades | 20 | 20 | 0 |
| Histórico de ações | 20 | 20 | 0 |
| Total acumulado | 86 | 86 | 0 |

Taxa de aprovação acumulada dos cenários executados: 100%.

## 11. Limitações e riscos remanescentes

- A autenticação foi simulada diretamente pelo SQL Editor.
- Não foram realizados testes de autenticação real pela aplicação.
- A geração automática dos registros de auditoria ainda não
  foi implementada.
- Os testes não validaram a integração entre operações
  administrativas e registros automáticos de auditoria.
- A existência da tabela e do registro afetado não é validada
  diretamente pelas restrições atuais.
- A chave estrangeira não garante, isoladamente, que o
  administrador informado esteja ativo ou corresponda ao
  usuário autenticado.
- A função btrim() utilizada nas restrições atuais não remove
  automaticamente todos os caracteres de espaçamento.
- A obrigatoriedade de justificativas para correções financeiras
  deverá ser implementada nas funções administrativas.
- Os bloqueios de escrita não se aplicam necessariamente ao
  proprietário do banco ou a outros perfis privilegiados.
- Não foram realizados testes de desempenho, concorrência
  ou integração nesta rodada.
- A taxa de aprovação não representa cobertura integral
  dos requisitos do sistema.

## 12. Próximas etapas

- Implementar a geração automática dos registros de auditoria.
- Integrar a auditoria às funções administrativas e financeiras.
- Validar a identificação do administrador responsável.
- Testar a atomicidade das operações e seus registros de auditoria.
- Aprimorar a validação de caracteres de espaçamento.
- Realizar testes de integração com a aplicação.
- Executar testes de regressão após novas implementações.
- Prosseguir com a estruturação do módulo financeiro.

## 13. Conclusão

A execução dos testes da tabela historico_acoes apresentou
resultados satisfatórios dentro do escopo definido, com
20 casos de teste executados e aprovados.

As restrições de integridade, os controles de acesso e as
permissões avaliadas apresentaram os comportamentos esperados.

A estrutura da tabela encontra-se aprovada para a continuidade
do desenvolvimento, considerando os cenários executados e
as limitações identificadas.

A validação completa do módulo de auditoria dependerá da
implementação das funções administrativas, da geração automática
dos registros e dos respectivos testes de integração.

## 14. Documentos relacionados

- [Casos de teste](../test-cases/casos-teste-historico-acoes.md)
- [Evidências de execução](../evidence/auditoria/evidencias-execucao.md)
- [Documentação geral de QA](../README.md)
- [Estrutura SQL da tabela](../../supabase/historico_acoes.sql)
