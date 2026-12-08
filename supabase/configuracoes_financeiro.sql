-- Projeto: Casa do Flecheiro 2.0
-- Etapa: 141.2
-- Data: 08/12/2026
-- Responsavel: Caroline Hoffmann Ferreira
--
-- Objetivo:
-- Adicionar uma data independente para o inicio
-- do controle financeiro.
--
-- A data permanece nula ate a implantacao oficial.

BEGIN;

ALTER TABLE public.configuracoes
ADD COLUMN data_inicio_financeiro DATE;

ALTER TABLE public.configuracoes
ADD CONSTRAINT configuracoes_data_financeiro_valida
CHECK (
    data_inicio_financeiro IS NULL
    OR isfinite(data_inicio_financeiro)
);

COMMIT;