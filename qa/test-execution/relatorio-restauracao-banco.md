# Relatório Técnico — Restauração do Banco de Dados

## 1. Identificação

- Projeto: Casa do Flecheiro
- Versão: 2.0 (em desenvolvimento)
- Responsável: Caroline Hoffmann Ferreira
- Plataforma: Supabase
- Banco de dados: PostgreSQL
- Data de validação: 03/12/2026
- Versão do documento: 1.0

## 2. Contextualização

Durante o desenvolvimento do sistema Casa do Flecheiro,
identificou-se a necessidade de preservar e versionar
a estrutura do banco de dados.

Parte dos comandos SQL utilizados durante a construção
do banco não havia sido salva individualmente, embora
as estruturas implementadas permanecessem disponíveis
no ambiente original.

Diante dessa situação, foi realizada a recuperação das
definições existentes no banco de dados, seguida da
organização dos scripts SQL e da validação da restauração
em um ambiente independente.

## 3. Objetivos

- Recuperar as definições da estrutura existente.
- Preservar as regras de negócio implementadas.
- Versionar os scripts SQL no GitHub.
- Validar a possibilidade de reconstrução do banco.
- Comparar as estruturas original e restaurada.
- Verificar o funcionamento das operações restauradas.
- Reduzir os riscos relacionados à perda de estruturas.

## 4. Ambientes utilizados

| Ambiente | Finalidade |
|---|---|
| Casa-do-Flecheiro1 | Banco principal de desenvolvimento |
| Casa-do-Flecheiro-Teste | Ambiente independente de restauração e testes |

A utilização de um ambiente independente permitiu
realizar as validações sem comprometer as estruturas
existentes no banco principal.

## 5. Ferramentas utilizadas

- Supabase.
- PostgreSQL.
- SQL Editor.
- Visual Studio Code.
- Git.
- GitHub.

## 6. Processo de recuperação

### 6.1 Levantamento da estrutura existente

Foram consultados os catálogos do PostgreSQL para
identificar e recuperar as definições dos objetos
existentes no banco de dados.

O levantamento contemplou:

- Tabelas.
- Colunas e tipos de dados.
- Restrições de integridade.
- Chaves primárias e estrangeiras.
- Índices.
- Funções.
- Gatilhos.
- Políticas de segurança.
- Permissões de acesso.

### 6.2 Organização dos scripts SQL

As definições recuperadas foram organizadas nos
seguintes arquivos:

- supabase/estrutura_inicial.sql
- supabase/funcoes_recuperadas.sql

Os arquivos foram versionados no repositório GitHub,
na branch feature/mobile-redesign.

Commit de referência:

b35f932 - chore: add recovered Supabase database schema

Os scripts constituem registros técnicos das estruturas
recuperadas. Sua utilização em outros ambientes exige
a observação das dependências e da ordem de execução.

### 6.3 Restauração em ambiente independente

Foi utilizado um projeto Supabase separado para
reconstruir e validar a estrutura recuperada.

Após a restauração, foram realizadas consultas
comparativas entre os ambientes, verificando a
equivalência dos objetos avaliados.

### 6.4 Preparação do ambiente de testes

Foram utilizados exclusivamente registros fictícios
para a preparação dos cenários de validação.

O ambiente recebeu:

- Um usuário de autenticação para testes.
- Um administrador ativo.
- Seis categorias de encontros.
- Uma configuração de início do controle.

## 7. Comparação estrutural

| Elemento | Banco original | Banco restaurado |
|---|---:|---:|
| Tabelas | 9 | 9 |
| Colunas | 57 | 57 |
| Funções da aplicação | 4 | 4 |
| Políticas de segurança | 14 | 14 |
| Índices | 16 | 16 |
| Restrições | 33 | 33 |

Além da comparação quantitativa, foram verificadas
as definições dos objetos, as permissões de acesso
e os mecanismos de segurança.

Foram utilizadas comparações por hash para verificar
a equivalência das definições avaliadas.

## 8. Validação de segurança

A validação contemplou:

- Habilitação de Row Level Security (RLS).
- Restrições de acesso anônimo.
- Permissões de usuários autenticados.
- Identificação de administradores autorizados.
- Bloqueio de usuários sem autorização.
- Restrições de exclusão direta.
- Bloqueio de inserções diretas nas tabelas de
  encontros e frequências.
- Preservação das permissões das funções.

Os resultados confirmaram o funcionamento dos
controles de acesso nos cenários executados.

## 9. Validação funcional

Foram realizados testes relacionados aos seguintes
componentes:

- Cadastro de membros.
- Histórico de situação dos membros.
- Inativação e reativação.
- Identificação de membros elegíveis.
- Registro de frequência coletiva.
- Validação de categorias.
- Validação de datas.
- Prevenção de duplicidade de solicitações.
- Controle de acesso às operações.

## 10. Resultados dos testes

| Indicador | Resultado |
|---|---:|
| Casos executados | 46 |
| Casos aprovados | 46 |
| Casos reprovados | 0 |
| Taxa de aprovação | 100% |

Os resultados correspondem à rodada de testes
documentada no catálogo de casos de teste e no
relatório de execução.

## 11. Verificação de dados residuais

Após a execução dos testes, foram verificadas as
quantidades de registros existentes nas tabelas.

Não foram identificados registros residuais de
membros, históricos, obrigações, encontros,
frequências ou ações administrativas.

Foram preservados os registros necessários à
preparação do ambiente de testes.

## 12. Riscos e limitações

- A recuperação concentrou-se na estrutura do banco,
  não em um backup completo de dados.
- Os scripts recuperados não constituem, isoladamente,
  uma estratégia completa de recuperação de desastres.
- A autenticação foi simulada durante os testes SQL.
- A integração com a interface não foi validada.
- Testes complementares de concorrência, desempenho
  e auditoria funcional permanecem necessários.
- O módulo financeiro ainda está em desenvolvimento.
- Algumas permissões de escrita necessitam de
  revisão e refinamento em etapas futuras.
- Parte das evidências históricas ainda precisa
  ser recuperada e documentada.

## 13. Lições aprendidas

A experiência demonstrou a importância de:

- Versionar alterações no banco de dados.
- Manter scripts SQL organizados.
- Separar ambientes de desenvolvimento e testes.
- Validar estruturas após processos de restauração.
- Documentar resultados esperados e obtidos.
- Executar testes positivos e negativos.
- Preservar a rastreabilidade das alterações.
- Proteger dados pessoais e credenciais.
- Realizar testes de regressão continuamente.

## 14. Recomendações para continuidade

- Versionar as próximas alterações estruturais.
- Organizar futuras alterações por migrations.
- Manter um ambiente independente de testes.
- Executar testes de regressão após modificações.
- Implementar uma estratégia de backup e recuperação.
- Ampliar progressivamente a automação dos testes.
- Validar os mecanismos de auditoria.
- Realizar testes de integração com a aplicação.

## 15. Conclusão

O processo de recuperação e restauração permitiu
reconstruir a estrutura avaliada do banco de dados
em um ambiente independente.

Os resultados estruturais e funcionais demonstraram
a preservação dos componentes e comportamentos
avaliados durante a rodada de testes.

A restauração foi considerada aprovada dentro do
escopo definido, permitindo a continuidade do
desenvolvimento do sistema Casa do Flecheiro.

A aprovação não substitui as validações necessárias
para uma futura disponibilização em produção.

## 16. Documentos relacionados

- [Estrutura SQL recuperada](../../supabase/estrutura_inicial.sql)
- [Funções recuperadas](../../supabase/funcoes_recuperadas.sql)
- [Plano de testes](../test-plans/plano-testes-restauracao.md)
- [Casos de teste](../test-cases/casos-teste-restauracao.md)
- [Relatório de execução](relatorio-execucao-restauracao.md)
- [Evidências de execução](../evidence/restauracao/evidencias-execucao.md)
