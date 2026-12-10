-- ============================================================
-- PROJETO: Casa do Flecheiro 2.0
-- MÓDULO: Financeiro
-- ARQUIVO: lancamentos_financeiros.sql
-- DATA: 10/12/2026
-- ============================================================
--
-- Objetivo:
-- Armazenar os lançamentos financeiros da instituição,
-- garantindo integridade, rastreabilidade e segurança.
--
-- Categorias:
--   mensalidade
--   doacao
--   outras_entradas
--
-- Dependências:
--   public.membros
--   public.administradores
--   public.eh_administrador()
--
-- ============================================================

BEGIN;

-- ============================================================
-- 1. CRIAÇÃO DA TABELA
-- ============================================================

CREATE TABLE public.lancamentos_financeiros (

    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),

    categoria TEXT NOT NULL,

    valor NUMERIC(10,2) NOT NULL,

    data_recebimento DATE NOT NULL,

    membro_id UUID
        REFERENCES public.membros(id)
        ON DELETE RESTRICT,

    nome_origem_externa TEXT,

    descricao TEXT,

    administrador_id UUID NOT NULL
        REFERENCES public.administradores(id)
        ON DELETE RESTRICT,

    criado_em TIMESTAMPTZ NOT NULL DEFAULT NOW(),

    cancelado_em TIMESTAMPTZ,

    cancelado_por UUID
        REFERENCES public.administradores(id)
        ON DELETE RESTRICT,

    motivo_cancelamento TEXT,

    solicitacao_id UUID NOT NULL UNIQUE,

    dados_solicitacao JSONB NOT NULL,

    -- Validação das categorias financeiras.

    CONSTRAINT financeiro_categoria_valida
        CHECK (
            categoria IN (
                'mensalidade',
                'doacao',
                'outras_entradas'
            )
        ),

    -- Validação do valor monetário.

    CONSTRAINT financeiro_valor_positivo
        CHECK (
            valor > 0
            AND valor <> 'NaN'::NUMERIC
            AND valor <> 'Infinity'::NUMERIC
        ),

    -- Impede datas infinitas.

    CONSTRAINT financeiro_data_valida
        CHECK (
            isfinite(data_recebimento)
        ),

    -- Impede a identificação simultânea de um membro
    -- e de uma origem externa.

    CONSTRAINT financeiro_origem_exclusiva
        CHECK (
            membro_id IS NULL
            OR nome_origem_externa IS NULL
        ),

    -- Mensalidades devem estar vinculadas a um membro.

    CONSTRAINT financeiro_mensalidade_membro
        CHECK (
            categoria <> 'mensalidade'
            OR (
                membro_id IS NOT NULL
                AND nome_origem_externa IS NULL
            )
        ),

    -- Impede nomes externos vazios ou compostos
    -- exclusivamente por espaços em branco.

    CONSTRAINT financeiro_nome_externo_valido
        CHECK (
            nome_origem_externa IS NULL
            OR nome_origem_externa ~ '[^[:space:]]'
        ),

    -- Validação das descrições informadas.

    CONSTRAINT financeiro_descricao_valida
        CHECK (
            descricao IS NULL
            OR descricao ~ '[^[:space:]]'
        ),

    -- Outras entradas exigem descrição.

    CONSTRAINT financeiro_descricao_obrigatoria
        CHECK (
            categoria <> 'outras_entradas'
            OR descricao IS NOT NULL
        ),

    -- Garante a consistência dos dados de cancelamento.

    CONSTRAINT financeiro_cancelamento_consistente
        CHECK (
            (
                cancelado_em IS NULL
                AND cancelado_por IS NULL
                AND motivo_cancelamento IS NULL
            )
            OR
            (
                cancelado_em IS NOT NULL
                AND isfinite(cancelado_em)
                AND cancelado_por IS NOT NULL
                AND motivo_cancelamento IS NOT NULL
                AND motivo_cancelamento ~ '[^[:space:]]'
            )
        ),

    -- Exige que os dados da solicitação sejam
    -- armazenados como um objeto JSON.

    CONSTRAINT financeiro_solicitacao_valida
        CHECK (
            jsonb_typeof(dados_solicitacao) = 'object'
        )

);

-- ============================================================
-- 2. SEGURANÇA INICIAL
-- ============================================================

ALTER TABLE public.lancamentos_financeiros
    ENABLE ROW LEVEL SECURITY;

REVOKE ALL ON TABLE public.lancamentos_financeiros
    FROM PUBLIC, anon, authenticated;

-- ============================================================
-- 3. ÍNDICES
-- ============================================================

CREATE INDEX idx_financeiro_data
    ON public.lancamentos_financeiros (
        data_recebimento
    );

CREATE INDEX idx_financeiro_categoria_data
    ON public.lancamentos_financeiros (
        categoria,
        data_recebimento
    );

CREATE INDEX idx_financeiro_membro
    ON public.lancamentos_financeiros (
        membro_id
    );

CREATE INDEX idx_financeiro_administrador
    ON public.lancamentos_financeiros (
        administrador_id
    );

CREATE INDEX idx_financeiro_cancelado_por
    ON public.lancamentos_financeiros (
        cancelado_por
    );

-- Índice auxiliar para identificação de lançamentos
-- semelhantes que ainda não foram cancelados.
--
-- Não representa uma restrição de unicidade.

CREATE INDEX idx_financeiro_similaridade
    ON public.lancamentos_financeiros (
        categoria,
        valor,
        data_recebimento,
        membro_id,
        (lower(btrim(nome_origem_externa)))
    )
    WHERE cancelado_em IS NULL;

-- ============================================================
-- 4. PERMISSÕES DE ACESSO
-- ============================================================

GRANT SELECT ON TABLE public.lancamentos_financeiros
    TO authenticated;

-- ============================================================
-- 5. POLÍTICA ROW LEVEL SECURITY
-- ============================================================

CREATE POLICY lancamentos_financeiros_consultar
    ON public.lancamentos_financeiros
    FOR SELECT
    TO authenticated
    USING (
        public.eh_administrador()
    );

COMMIT;

-- ============================================================
-- 6. OBSERVAÇÕES DE IMPLEMENTAÇÃO
-- ============================================================
--
-- A tabela permite exclusivamente entradas financeiras.
--
-- Administradores ativos podem consultar os lançamentos.
--
-- Usuários anônimos não possuem acesso à tabela.
--
-- Operações diretas de INSERT, UPDATE e DELETE não são
-- permitidas ao perfil authenticated.
--
-- As operações de escrita deverão ocorrer por meio de
-- funções financeiras protegidas.
--
-- Implementações futuras:
--
-- - Validação da data de início financeiro.
-- - Validação de datas futuras.
-- - Validação da precisão monetária antes do armazenamento.
-- - Validação do administrador responsável pela operação.
-- - Idempotência das solicitações.
-- - Identificação e confirmação de lançamentos semelhantes.
-- - Preservação dos dados originais da solicitação.
-- - Correção e cancelamento mediante justificativa.
-- - Auditoria das operações financeiras.
-- - Distribuição dos pagamentos de mensalidades.
-- - Exclusão dos lançamentos cancelados dos totais.
--
-- Pendência de implantação:
--
-- Garantir a existência do registro inicial na tabela
-- public.configuracoes e definir as datas oficiais de
-- início dos controles.
--
-- ============================================================
-- FIM DO ARQUIVO
-- ============================================================