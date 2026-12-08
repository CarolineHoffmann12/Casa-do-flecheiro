# Casos de Teste — Configurações do Controle Financeiro

## 1. Identificação

- Projeto: Casa do Flecheiro 2.0
- Módulo: Configurações do controle financeiro
- Etapa: 141.2
- Data: 08/12/2026
- Responsável: Caroline Hoffmann Ferreira
- Ambiente: Supabase — Casa-do-Flecheiro1
- Tipo de teste: Funcional, integridade e segurança

## 2. Objetivo

Validar a inclusão do campo data_inicio_financeiro na tabela
public.configuracoes, garantindo a integridade dos dados,
a independência entre as datas de controle e a segurança
das operações de alteração.

## 3. Pré-condições

- Tabela public.configuracoes existente.
- Campo data_inicio_financeiro criado.
- Restrição configuracoes_data_financeiro_valida implementada.
- Administrador ativo cadastrado.
- Permissões de acesso configuradas.

## 4. Casos de teste

### CT-CFG-001 — Data financeira nula

- Objetivo: Validar a possibilidade de manter o controle
  financeiro sem uma data de início definida.
- Procedimento: Inserir uma configuração com o campo
  data_inicio_financeiro igual a NULL.
- Resultado esperado: Registro aceito pelo banco de dados.
- Prioridade: Alta.

### CT-CFG-002 — Data financeira válida

- Objetivo: Validar o armazenamento de uma data válida.
- Dados de entrada: 2027-01-01.
- Procedimento: Inserir ou atualizar temporariamente
  a configuração com a data informada.
- Resultado esperado: Data armazenada corretamente.
- Prioridade: Alta.

### CT-CFG-003 — Data infinita positiva

- Objetivo: Impedir o armazenamento de uma data infinita.
- Dados de entrada: infinity.
- Procedimento: Tentar inserir uma data infinita positiva.
- Resultado esperado: Erro 23514, associado à restrição
  configuracoes_data_financeiro_valida.
- Prioridade: Alta.

### CT-CFG-004 — Data infinita negativa

- Objetivo: Impedir o armazenamento de uma data infinita
  negativa.
- Dados de entrada: -infinity.
- Procedimento: Tentar inserir uma data infinita negativa.
- Resultado esperado: Erro 23514, associado à restrição
  configuracoes_data_financeiro_valida.
- Prioridade: Alta.

### CT-CFG-005 — Independência das datas de controle

- Objetivo: Garantir que a alteração da data financeira
  não modifique a data de início do controle de frequência.
- Dados de entrada:
  - Data de início do controle: 2026-12-01.
  - Data financeira inicial: 2027-01-01.
  - Nova data financeira: 2027-02-01.
- Procedimento: Alterar exclusivamente o campo
  data_inicio_financeiro e consultar os dois campos.
- Resultado esperado: Data de controle preservada e
  data financeira atualizada corretamente.
- Prioridade: Alta.

### CT-CFG-006 — Bloqueio de alteração direta

- Objetivo: Impedir alterações diretas nas configurações
  por usuários autenticados, inclusive administradores.
- Procedimento: Simular um administrador ativo utilizando
  o papel authenticated e executar um comando UPDATE.
- Resultado esperado: Erro 42501 — permission denied.
- Prioridade: Crítica.

### CT-CFG-007 — Verificação de dados residuais

- Objetivo: Garantir que os testes não deixaram registros
  temporários nas tabelas verificadas.
- Procedimento: Encerrar as transações e consultar
  a quantidade de registros nas tabelas relacionadas.
- Resultado esperado:
  - Configurações: 0.
  - Financeiro configurado: 0.
  - Histórico de ações: 0.
  - Valores das mensalidades: 0.
  - Administradores: 1.
  - Administradores ativos: 1.
  - Membros: 0.
  - Encontros: 0.
  - Frequências: 0.
- Prioridade: Alta.

## 5. Critérios de aceitação

- Aceitar datas válidas e valores nulos.
- Rejeitar datas infinitas positivas e negativas.
- Preservar a independência entre as datas de controle.
- Bloquear alterações diretas por usuários autenticados.
- Preservar o estado esperado das tabelas verificadas
  após a execução dos testes.

## 6. Limitações

Os testes foram planejados para execução diretamente
no SQL Editor do Supabase, utilizando transações
temporárias e simulação de permissões.

A autenticação real pela aplicação, as funções de
configuração financeira e as regras de negócio
dependentes da data de início financeiro deverão
ser validadas em etapas posteriores.
