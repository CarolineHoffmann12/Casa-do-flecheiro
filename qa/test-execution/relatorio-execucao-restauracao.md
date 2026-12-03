# Relatório de Execução de Testes — Restauração do Banco de Dados

## 1. Identificação

- Projeto: Casa do Flecheiro
- Versão: 2.0 (em desenvolvimento)
- Responsável pelos testes: Caroline Hoffmann Ferreira
- Ambiente: Casa-do-Flecheiro-Teste
- Plataforma: Supabase
- Banco de dados: PostgreSQL
- Data de execução: 03/12/2026
- Tipo de execução: Manual
- Versão do documento: 1.0

## 2. Objetivo

Apresentar os resultados obtidos durante a execução dos
testes de restauração do banco de dados do sistema Casa
do Flecheiro, avaliando a preservação das estruturas,
das regras de negócio, das permissões de acesso e dos
mecanismos de integridade dos dados.

## 3. Resumo executivo

Foram executados 46 casos de teste em um ambiente
independente, contemplando validações estruturais,
funcionais, de segurança e de integridade de dados.

Todos os cenários executados apresentaram resultados
compatíveis com os comportamentos esperados, incluindo
os bloqueios previstos nos testes negativos.

A verificação final confirmou a ausência de registros
residuais gerados pelos testes e a preservação das
configurações iniciais do ambiente.

## 4. Métricas de execução

| Indicador | Resultado |
|---|---:|
| Casos executados | 46 |
| Casos aprovados (PASS) | 46 |
| Casos reprovados (FAIL) | 0 |
| Taxa de aprovação | 100% |
| Taxa de reprovação | 0% |

### 4.1 Distribuição dos testes por categoria

| Categoria | Executados | Aprovados | Reprovados |
|---|---:|---:|---:|
| Validação estrutural e restauração | 15 | 15 | 0 |
| Controle de acesso | 5 | 5 | 0 |
| Cadastro e histórico de membros | 9 | 9 | 0 |
| Frequência coletiva | 16 | 16 | 0 |
| Integridade após execução | 1 | 1 | 0 |
| Total | 46 | 46 | 0 |

### 4.2 Cálculo da taxa de aprovação

Taxa de aprovação = (Casos aprovados / Casos executados) x 100

Taxa de aprovação = (46 / 46) x 100 = 100%

## 5. Resultados por categoria

### 5.1 Validação estrutural

A estrutura restaurada apresentou equivalência com
a estrutura do banco de dados original nos elementos
comparados durante os testes.

| Elemento | Quantidade |
|---|---:|
| Tabelas | 9 |
| Colunas | 57 |
| Funções da aplicação | 4 |
| Políticas de segurança | 14 |
| Índices | 16 |
| Restrições | 33 |

Também foram verificadas as definições das funções,
as permissões de acesso, os gatilhos e as políticas
de Row Level Security (RLS).

### 5.2 Controle de acesso

Os testes demonstraram que as operações avaliadas
respeitaram as permissões administrativas estabelecidas.

Foram verificadas situações envolvendo administradores
ativos, administradores inativos e usuários sem
autorização administrativa.

### 5.3 Cadastro e histórico de membros

Os cenários executados confirmaram o funcionamento
do cadastro de membros, do registro automático do
histórico de situação e da preservação das informações
durante operações de inativação e reativação.

Também foram verificadas restrições de acesso,
atualização e exclusão de registros.

### 5.4 Frequência coletiva

Os testes confirmaram o funcionamento dos cenários
avaliados de registro de encontros e frequências,
incluindo:

- Identificação de membros elegíveis.
- Registro de presenças e ausências.
- Bloqueio de membros não elegíveis.
- Bloqueio de membros duplicados.
- Bloqueio de categorias inválidas ou inativas.
- Bloqueio de datas não permitidas.
- Validação de listas de membros desatualizadas.
- Prevenção de duplicidade por reenvio de solicitação.
- Bloqueio de operações sem autorização.
- Bloqueio de inserções diretas nas tabelas.

### 5.5 Integridade após execução

A consulta final confirmou que os registros temporários
utilizados durante os testes não permaneceram nas
tabelas avaliadas.

Foram preservados os seguintes registros de preparação
do ambiente:

- 6 categorias de encontros ativas.
- 1 administrador de testes ativo.
- 1 registro de configuração.

## 6. Defeitos identificados

Não foram registradas reprovações nos 46 casos
consolidados desta rodada de testes.

Os erros SQL apresentados nos cenários negativos
corresponderam aos bloqueios esperados.

A ausência de reprovações nesta execução não implica
ausência de defeitos em todo o sistema.

## 7. Riscos e limitações

- Os testes foram executados manualmente.
- A autenticação foi simulada no banco de dados.
- A interface da aplicação não foi avaliada nesta rodada.
- Não foram realizados testes completos de desempenho.
- Não foram realizados testes de concorrência nesta rodada.
- A auditoria funcional necessita de testes complementares.
- O módulo financeiro ainda está em desenvolvimento.
- O módulo de obrigações necessita de validação complementar.
- Parte dos registros históricos de execução necessita
  de detalhamento individual.
- As evidências disponíveis deverão ser organizadas
  e vinculadas aos respectivos casos de teste.

## 8. Recomendações

- Manter a estrutura do banco de dados versionada.
- Preservar um ambiente independente para testes.
- Executar testes de regressão após alterações.
- Ampliar a cobertura dos testes de segurança.
- Implementar testes automatizados futuramente.
- Validar a integração entre a aplicação e o Supabase.
- Documentar os defeitos encontrados nas próximas etapas.
- Utilizar exclusivamente dados fictícios nas evidências
  destinadas ao portfólio público.

## 9. Conclusão

A rodada de testes de restauração foi concluída com
46 casos aprovados e nenhuma reprovação registrada.

Os resultados demonstram que as estruturas e os
comportamentos avaliados foram preservados no ambiente
restaurado, conforme os critérios estabelecidos.

O banco de dados restaurado foi considerado aprovado
para continuidade do desenvolvimento e realização
de testes complementares.

Essa aprovação está limitada ao escopo executado e
não representa uma autorização para disponibilização
do sistema em produção.

## 10. Documentos relacionados

- [Plano de testes](../test-plans/plano-testes-restauracao.md)
- [Casos de teste](../test-cases/casos-teste-restauracao.md)
