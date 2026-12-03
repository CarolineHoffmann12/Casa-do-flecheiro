# Plano de Testes — Restauração do Banco de Dados

## 1. Identificação do projeto

- Projeto: Casa do Flecheiro
- Versão do sistema: 2.0 (em desenvolvimento)
- Responsável pelos testes: Caroline Hoffmann Ferreira
- Ambiente: Casa-do-Flecheiro-Teste
- Banco de dados: PostgreSQL
- Plataforma: Supabase
- Versão do documento: 1.0

## 2. Objetivo

Validar a restauração da estrutura do banco de dados do sistema
Casa do Flecheiro, verificando se as tabelas, funções, restrições,
relacionamentos, políticas de segurança e regras de negócio
foram corretamente preservados.

## 3. Escopo dos testes

- Estrutura das tabelas.
- Colunas e tipos de dados.
- Restrições de integridade.
- Índices e relacionamentos.
- Funções do banco de dados.
- Gatilhos (triggers).
- Políticas de Row Level Security (RLS).
- Permissões de acesso.
- Cadastro de membros.
- Histórico de situação dos membros.
- Registro de frequência coletiva.
- Validação das regras de negócio.
- Prevenção de registros duplicados.
- Verificação de dados residuais.

## 4. Tipos de testes

- Testes estruturais.
- Testes funcionais.
- Testes positivos.
- Testes negativos.
- Testes de segurança e controle de acesso.
- Testes de integridade de dados.
- Testes de regressão.
- Testes de idempotência.

## 5. Ambiente de testes

Os testes foram executados em um projeto Supabase independente,
denominado Casa-do-Flecheiro-Teste, evitando alterações no banco
de dados principal.

Foram utilizados dados fictícios e sessões simuladas de usuários
autorizados e não autorizados.

## 6. Ferramentas utilizadas

- Supabase.
- PostgreSQL.
- SQL Editor.
- Visual Studio Code.
- Git.
- GitHub.

## 7. Estratégia de execução

A estratégia consiste na execução manual de consultas SQL,
comparando os resultados obtidos com os resultados esperados
para cada cenário.

As operações temporárias são executadas, sempre que aplicável,
dentro de transações com ROLLBACK, evitando a permanência
dos registros fictícios no banco de dados.

## 8. Critérios de aprovação

Um caso de teste será considerado aprovado (PASS) quando
o resultado obtido corresponder ao resultado esperado.

Um caso de teste será considerado reprovado (FAIL) quando
houver divergência entre o comportamento esperado e o
comportamento apresentado pelo sistema.

Erros previstos em cenários negativos serão considerados
resultados válidos quando corresponderem ao bloqueio esperado.

## 9. Critérios de encerramento

- Execução dos casos de teste definidos para a rodada.
- Registro dos resultados obtidos.
- Ausência de falhas não tratadas nos cenários executados.
- Verificação da integridade dos dados após os testes.
- Documentação dos resultados e das limitações identificadas.

## 10. Limitações

Esta rodada de testes concentra-se na restauração e validação
do banco de dados.

Não contempla a validação completa da interface, autenticação
real pela aplicação, desempenho, concorrência, auditoria
funcional ou dos módulos financeiros ainda em desenvolvimento.

A aprovação dos cenários executados não representa uma
garantia de ausência de defeitos em todo o sistema.

## 11. Entregáveis

- Plano de testes.
- Documentação dos casos de teste.
- Relatório de execução.
- Evidências disponíveis.
- Relatório de validação da restauração.
