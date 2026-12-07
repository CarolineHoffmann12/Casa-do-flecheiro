
# Casos de Teste — Histórico de Ações

## 1. Identificação

- Projeto: Casa do Flecheiro 2.0
- Módulo: Auditoria e rastreabilidade
- Tabela: public.historico_acoes
- Responsável pelos testes: Caroline Hoffmann Ferreira
- Data de execução: 07/12/2026
- Ambiente: Supabase / PostgreSQL
- Tipo de execução: Manual
- Status: Concluído

## 2. Objetivo

Validar a estrutura, a integridade dos dados, as restrições e os
controles de acesso da tabela historico_acoes, responsável pelo
armazenamento dos registros de auditoria do sistema.

Os testes buscam verificar a capacidade de armazenamento das ações
administrativas, a preservação dos dados anteriores e posteriores
às alterações e a proteção contra acessos e modificações não autorizados.

## 3. Escopo dos testes

- Registro de ações administrativas.
- Validação dos tipos de ação permitidos.
- Validação dos campos obrigatórios contemplados nos cenários.
- Validação das justificativas de cancelamento.
- Integridade referencial.
- Controle de acesso baseado em RLS.
- Bloqueio de inserções, atualizações e exclusões diretas.
- Verificação de dados residuais.

## 4. Pré-condições

- Tabela historico_acoes criada.
- Restrições e índices configurados.
- Row Level Security (RLS) habilitado.
- Política historico_acoes_consultar configurada.
- Existência de um administrador ativo.
- Função eh_administrador() disponível.
- Ambiente sem registros operacionais nas tabelas testadas.

## 5. Metodologia

Os testes foram executados manualmente por meio do SQL Editor
do Supabase, utilizando comandos SQL para simular cenários
positivos, negativos e de segurança.

As operações temporárias foram realizadas em transações,
utilizando BEGIN e ROLLBACK para evitar a persistência
dos dados de teste.

Nos testes de segurança, foram utilizados os perfis authenticated
e anon, com simulação da identidade do usuário quando necessário.

## 6. Casos de teste funcionais

### CT-AUD-001 — Registro válido de criação

- Tipo: Funcional positivo.
- Objetivo: Validar o armazenamento de uma ação de criação.
- Procedimento: Inserir um registro com ação criacao, administrador
  válido e dados novos em JSONB.
- Resultado esperado: Registro aceito, UUID e data gerados
  automaticamente, dados anteriores e motivo nulos.
- Resultado obtido: Conforme esperado.
- Status: PASS.

### CT-AUD-002 — Registro válido de atualização

- Tipo: Funcional positivo.
- Objetivo: Validar o armazenamento dos dados anteriores e novos.
- Procedimento: Inserir uma ação atualizacao, simulando a alteração
  do valor de R$ 50,00 para R$ 60,00.
- Resultado esperado: Registro aceito com os dois estados
  armazenados em JSONB e motivo preenchido.
- Resultado obtido: Conforme esperado.
- Status: PASS.

### CT-AUD-003 — Registro válido de cancelamento

- Tipo: Funcional positivo.
- Objetivo: Validar um cancelamento acompanhado de justificativa.
- Procedimento: Inserir uma ação cancelamento com dados anteriores,
  dados novos e motivo válido.
- Resultado esperado: Registro aceito.
- Resultado obtido: Conforme esperado.
- Status: PASS.

### CT-AUD-004 — Cancelamento sem justificativa

- Tipo: Funcional negativo.
- Objetivo: Impedir cancelamentos com motivo nulo.
- Procedimento: Inserir uma ação cancelamento com motivo NULL.
- Resultado esperado: Erro SQLSTATE 23514.
- Restrição: historico_motivo_obrigatorio.
- Resultado obtido: Erro 23514 na restrição esperada.
- Status: PASS.

### CT-AUD-005 — Cancelamento com justificativa vazia

- Tipo: Funcional negativo.
- Objetivo: Impedir cancelamentos com justificativa vazia.
- Procedimento: Inserir uma ação cancelamento com motivo igual a ''.
- Resultado esperado: Erro SQLSTATE 23514.
- Restrição: historico_motivo_obrigatorio.
- Resultado obtido: Erro 23514 na restrição esperada.
- Status: PASS.

### CT-AUD-006 — Cancelamento com justificativa contendo espaços

- Tipo: Funcional negativo.
- Objetivo: Impedir justificativas compostas apenas por espaços comuns.
- Procedimento: Inserir uma ação cancelamento com três espaços no motivo.
- Resultado esperado: Erro SQLSTATE 23514.
- Restrição: historico_motivo_obrigatorio.
- Resultado obtido: Erro 23514 na restrição esperada.
- Status: PASS.

### CT-AUD-007 — Registro com tipo de ação inválido

- Tipo: Funcional negativo.
- Objetivo: Impedir o armazenamento de ações não previstas.
- Procedimento: Inserir um registro com ação exclusao.
- Resultado esperado: Erro SQLSTATE 23514.
- Restrição: historico_acoes_acao_check.
- Resultado obtido: Erro 23514 na restrição esperada.
- Status: PASS.

### CT-AUD-008 — Registro com nome da tabela vazio

- Tipo: Funcional negativo.
- Objetivo: Impedir registros sem identificação textual da tabela afetada.
- Procedimento: Inserir um registro com tabela_afetada igual a ''.
- Resultado esperado: Erro SQLSTATE 23514.
- Restrição: historico_acoes_tabela_afetada_check.
- Resultado obtido: Erro 23514 na restrição esperada.
- Status: PASS.

### CT-AUD-009 — Registro com nome da tabela contendo espaços

- Tipo: Funcional negativo.
- Objetivo: Impedir nomes de tabelas compostos apenas por espaços comuns.
- Procedimento: Inserir um registro com três espaços em tabela_afetada.
- Resultado esperado: Erro SQLSTATE 23514.
- Restrição: historico_acoes_tabela_afetada_check.
- Resultado obtido: Erro 23514 na restrição esperada.
- Status: PASS.

### CT-AUD-010 — Registro com administrador inexistente

- Tipo: Integridade referencial.
- Objetivo: Impedir registros vinculados a administradores inexistentes.
- Procedimento: Inserir um registro utilizando um UUID inexistente
  no campo administrador_id.
- Resultado esperado: Erro SQLSTATE 23503.
- Restrição: historico_acoes_administrador_id_fkey.
- Resultado obtido: Erro 23503 na restrição esperada.
- Status: PASS.

### CT-AUD-011 — Registro válido de inativação

- Tipo: Funcional positivo.
- Objetivo: Validar o armazenamento de uma ação de inativação.
- Procedimento: Inserir uma ação inativacao vinculada à tabela membros,
  simulando a mudança de situação de ativo para inativo.
- Resultado esperado: Registro aceito com os estados anterior e novo.
- Resultado obtido: Conforme esperado.
- Status: PASS.

### CT-AUD-012 — Registro válido de reativação

- Tipo: Funcional positivo.
- Objetivo: Validar o armazenamento de uma ação de reativação.
- Procedimento: Inserir uma ação reativacao vinculada à tabela membros,
  simulando a mudança de situação de inativo para ativo.
- Resultado esperado: Registro aceito com os estados anterior e novo.
- Resultado obtido: Conforme esperado.
- Status: PASS.

## 7. Casos de teste de segurança

### CT-AUD-013 — Consulta por administrador ativo

- Tipo: Segurança / Controle de acesso.
- Objetivo: Permitir a consulta por administradores ativos.
- Procedimento: Criar um registro temporário, simular a identidade
  de um administrador ativo e executar a consulta como authenticated.
- Resultado esperado: Administrador autorizado, um registro visível
  e ação criacao.
- Resultado obtido: true, 1, criacao.
- Status: PASS.

### CT-AUD-014 — Consulta por usuário não administrador

- Tipo: Segurança / Controle de acesso.
- Objetivo: Impedir a visualização por usuários sem autorização.
- Procedimento: Criar um registro temporário e simular um usuário
  autenticado com UUID não cadastrado como administrador.
- Resultado esperado: Administrador não autorizado e nenhum
  registro visível.
- Resultado obtido: false, 0, NULL.
- Status: PASS.

### CT-AUD-015 — Consulta por administrador inativo

- Tipo: Segurança / Controle de acesso.
- Objetivo: Impedir o acesso de administradores inativos.
- Procedimento: Criar um registro temporário, inativar o administrador
  dentro de uma transação e executar a consulta como authenticated.
- Resultado esperado: Administrador não autorizado e nenhum
  registro visível.
- Resultado obtido: false, 0, NULL.
- Status: PASS.

### CT-AUD-016 — Inserção direta por administrador

- Tipo: Segurança / Permissões.
- Objetivo: Impedir a criação direta de registros de auditoria
  pelo perfil autenticado.
- Procedimento: Simular um administrador ativo e executar INSERT.
- Resultado esperado: Erro SQLSTATE 42501.
- Resultado obtido: Permission denied for table historico_acoes.
- Status: PASS.

### CT-AUD-017 — Atualização direta por administrador

- Tipo: Segurança / Permissões.
- Objetivo: Impedir alterações diretas nos registros de auditoria.
- Procedimento: Criar um registro temporário, simular um administrador
  ativo e executar UPDATE.
- Resultado esperado: Erro SQLSTATE 42501.
- Resultado obtido: Permission denied for table historico_acoes.
- Status: PASS.

### CT-AUD-018 — Exclusão direta por administrador

- Tipo: Segurança / Permissões.
- Objetivo: Impedir a exclusão direta dos registros de auditoria.
- Procedimento: Criar um registro temporário, simular um administrador
  ativo e executar DELETE.
- Resultado esperado: Erro SQLSTATE 42501.
- Resultado obtido: Permission denied for table historico_acoes.
- Status: PASS.

### CT-AUD-019 — Consulta por usuário anônimo

- Tipo: Segurança / Permissões.
- Objetivo: Impedir o acesso ao histórico por usuários anônimos.
- Procedimento: Criar um registro temporário, assumir o perfil anon
  e executar SELECT.
- Resultado esperado: Erro SQLSTATE 42501.
- Resultado obtido: Permission denied for table historico_acoes.
- Status: PASS.

## 8. Verificação de dados residuais

### CT-AUD-020 — Verificação de integridade após os testes

- Tipo: Integridade / Verificação pós-execução.
- Objetivo: Confirmar a ausência de registros temporários nas
  tabelas verificadas e a preservação do administrador ativo.
- Procedimento: Consultar a quantidade de registros nas tabelas
  envolvidas após a conclusão dos testes.

| Indicador | Esperado | Obtido |
|---|---:|---:|
| Histórico de ações | 0 | 0 |
| Histórico de valores das mensalidades | 0 | 0 |
| Administradores | 1 | 1 |
| Administradores ativos | 1 | 1 |
| Membros | 0 | 0 |
| Encontros | 0 | 0 |
| Frequências | 0 | 0 |

- Resultado obtido: Conforme esperado.
- Status: PASS.

## 9. Resumo dos resultados

| Categoria | Executados | Aprovados | Reprovados |
|---|---:|---:|---:|
| Testes funcionais | 12 | 12 | 0 |
| Testes de segurança | 7 | 7 | 0 |
| Verificação de dados residuais | 1 | 1 | 0 |
| Total | 20 | 20 | 0 |

Taxa de aprovação dos cenários executados: 100%.

## 10. Limitações e testes futuros

- A autenticação foi simulada diretamente pelo SQL Editor.
- Os testes não contemplaram a autenticação real pela aplicação.
- A geração automática dos registros de auditoria ainda não foi
  implementada.
- As operações de criação, atualização, cancelamento, inativação
  e reativação foram simuladas na tabela de auditoria.
- A existência da tabela e do registro afetado não é validada
  diretamente pelas restrições atuais.
- A chave estrangeira do administrador não valida, isoladamente,
  sua situação ativa ou sua correspondência com o usuário autenticado.
- Tabulações, quebras de linha e outros caracteres de espaçamento
  deverão ser contemplados em testes adicionais.
- A obrigatoriedade de justificativas para correções financeiras
  deverá ser implementada e validada nas funções administrativas.
- Os bloqueios de escrita foram testados para o perfil autenticado,
  não para o proprietário do banco de dados.
- A taxa de aprovação não representa cobertura integral do sistema.

## 11. Documentos relacionados

- [Relatório de execução](../test-execution/relatorio-execucao-historico-acoes.md)
- [Evidências de execução](../evidence/auditoria/evidencias-execucao.md)
- [Documentação geral de QA](../README.md)
- [Estrutura SQL da tabela](../../supabase/historico_acoes.sql)
