# Evidências de Testes — Casa do Flecheiro

## 1. Objetivo

Esta pasta destina-se ao armazenamento das evidências
obtidas durante a execução dos testes do sistema
Casa do Flecheiro 2.0.

As evidências permitem demonstrar os comportamentos
observados, facilitar a rastreabilidade dos testes
e auxiliar em futuras validações de regressão.

## 2. Tipos de evidências

- Capturas de tela do SQL Editor.
- Resultados de consultas SQL.
- Mensagens de erro esperadas.
- Resultados de validações estruturais.
- Registros de execução de testes funcionais.
- Resultados de testes de segurança.
- Registros de integridade dos dados.

## 3. Padronização dos arquivos

As evidências devem seguir o seguinte padrão:

CT-REST-XXX-descricao-do-cenario.png

Exemplos de nomenclatura:

- CT-REST-016-administrador-ativo.png
- CT-REST-021-cadastro-membro.png
- CT-REST-031-chamada-coletiva.png
- CT-REST-035-idempotencia.png
- CT-REST-043-acesso-nao-autorizado.png
- CT-REST-046-integridade-final.png

## 4. Evidências textuais

Quando não houver captura de tela disponível,
o resultado original da execução poderá ser
registrado em um arquivo de texto.

O registro deverá identificar o caso de teste,
o resultado esperado e o resultado obtido.

Não deverão ser produzidas evidências fictícias
para substituir registros indisponíveis.

## 5. Segurança e privacidade

Todas as evidências disponibilizadas neste
repositório deverão utilizar dados fictícios.

Não deverão ser publicados:

- Senhas.
- Tokens de autenticação.
- Chaves privadas ou credenciais.
- Dados pessoais de membros.
- Informações religiosas de pessoas identificáveis.
- Informações sensíveis do ambiente de produção.

## 6. Rastreabilidade

Cada evidência deverá estar associada ao
identificador do respectivo caso de teste.

## 7. Documentos relacionados

- [Plano de testes](../test-plans/plano-testes-restauracao.md)
- [Casos de teste](../test-cases/casos-teste-restauracao.md)
- [Relatório de execução](../test-execution/relatorio-execucao-restauracao.md)
