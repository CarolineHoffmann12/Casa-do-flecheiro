# Relatório de Execução de Testes — Histórico de Valores das Mensalidades

## 1. Identificação

- Projeto: Casa do Flecheiro 2.0
- Módulo: Financeiro
- Componente: historico_valores_mensalidades
- Plataforma: Supabase
- Banco de dados: PostgreSQL
- Ambiente: Casa-do-Flecheiro1
- Data de execução: 03/12/2026
- Tipo de execução: Manual
- Status: Concluído

## 2. Objetivo

Avaliar o comportamento da tabela responsável pelo
histórico de valores das mensalidades, verificando
a integridade dos dados, as restrições implementadas,
a preservação do histórico e os mecanismos de
controle de acesso.

## 3. Metodologia

Os testes foram executados manualmente por meio do
SQL Editor do Supabase, utilizando comandos SQL
para simular operações válidas e inválidas.

Foram realizadas verificações estruturais, testes
funcionais positivos e negativos, testes de segurança
e validação dos dados residuais.

Os registros utilizados durante os testes foram
temporários, com utilização de transações e ROLLBACK
para preservar o estado original do banco de dados.

Os testes de segurança utilizaram a simulação das
roles authenticated e anon, além da identificação
de administradores ativos, inativos e usuários
não autorizados.

## 4. Validações estruturais

Antes da execução dos casos de teste, foram
verificados os seguintes componentes:

- Existência da tabela.
- Estrutura das oito colunas.
- Tipos de dados.
- Valores padrão.
- Obrigatoriedade dos campos.
- Chave primária.
- Chaves estrangeiras.
- Restrições CHECK.
- Índice único parcial.
- Habilitação do Row Level Security.
- Política de consulta.
- Permissões de acesso.

As verificações estruturais apresentaram resultados
compatíveis com a configuração planejada.

## 5. Resultados da execução

| Categoria | Executados | Aprovados | Reprovados |
|---|---:|---:|---:|
| Testes funcionais | 12 | 12 | 0 |
| Testes de segurança | 7 | 7 | 0 |
| Verificação de dados residuais | 1 | 1 | 0 |
| Total | 20 | 20 | 0 |

Taxa de aprovação: 100%.

## 6. Resultados funcionais

Os testes confirmaram que o banco de dados:

- Aceita valores monetários válidos.
- Rejeita valores iguais a zero.
- Rejeita valores negativos.
- Rejeita valores especiais NaN.
- Rejeita vigências fora do primeiro dia do mês.
- Rejeita datas de vigência infinitas positivas.
- Impede vigências duplicadas não canceladas.
- Impede referências a administradores inexistentes.
- Rejeita cancelamentos incompletos.
- Rejeita justificativas contendo apenas espaços.
- Permite cancelamentos com informações completas.
- Permite substituir valores cancelados,
  preservando o histórico anterior.

## 7. Resultados de segurança

Os testes confirmaram que:

- Administradores ativos podem consultar os registros.
- Usuários não autorizados não visualizam os registros.
- Administradores inativos não visualizam os registros.
- Usuários autenticados não podem inserir diretamente.
- Usuários autenticados não podem atualizar diretamente.
- Usuários autenticados não podem excluir diretamente.
- Usuários anônimos não podem consultar a tabela.

As operações de escrita deverão ser disponibilizadas
posteriormente por funções administrativas seguras.

## 8. Códigos de erro validados

| Código SQLSTATE | Descrição |
|---|---|
| 23514 | Violação de restrição CHECK |
| 23505 | Violação de unicidade |
| 23503 | Violação de chave estrangeira |
| 42501 | Permissão insuficiente |

Os erros apresentados durante os testes negativos
corresponderam aos resultados esperados e não foram
classificados como defeitos.

## 9. Verificação dos dados residuais

Após a execução dos testes, foi realizada uma
consulta para verificar o estado do banco de dados.

| Tabela ou indicador | Quantidade |
|---|---:|
| Histórico de valores das mensalidades | 0 |
| Histórico de ações | 0 |
| Administradores | 1 |
| Administradores ativos | 1 |
| Membros | 0 |
| Encontros | 0 |
| Frequências | 0 |

A verificação confirmou a ausência de registros
temporários nas tabelas consultadas e a preservação
do administrador ativo.

## 10. Gestão de defeitos

- Defeitos identificados nesta rodada: 0.
- Casos de teste reprovados: 0.
- Casos de teste bloqueados: 0.
- Necessidade de correção durante a execução: Não.

Nenhum defeito foi identificado dentro do escopo
dos cenários executados.

## 11. Riscos e limitações

A taxa de aprovação não representa cobertura
integral do módulo financeiro.

Os testes foram realizados diretamente no banco
de dados, sem integração com a interface da aplicação.

Permanecem pendentes:

- Validação das funções administrativas.
- Bloqueio de reajustes retroativos.
- Auditoria automática das operações.
- Testes de concorrência.
- Testes de atomicidade das funções financeiras.
- Testes de autenticação real.
- Testes de integração.
- Testes de interface.
- Testes de regressão.

## 12. Documentação relacionada

- [Casos de teste](../test-cases/casos-teste-historico-valores-mensalidades.md)
- [Estrutura SQL](../../supabase/historico_valores_mensalidades.sql)

## 13. Parecer final de QA

Resultado: APROVADO NO ESCOPO TESTADO.

A tabela historico_valores_mensalidades apresentou
resultados satisfatórios nos 20 casos de teste
executados, atendendo aos critérios de integridade
e segurança avaliados.

Recomenda-se a continuidade do desenvolvimento
do módulo financeiro, acompanhada da execução
de novos testes funcionais, de segurança,
integração e regressão.
