BEGIN;

CREATE TABLE public.historico_valores_mensalidades (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),

    valor NUMERIC(10,2) NOT NULL,

    vigencia_inicio DATE NOT NULL,

    administrador_id UUID NOT NULL
        REFERENCES public.administradores(id)
        ON DELETE RESTRICT,

    criado_em TIMESTAMPTZ NOT NULL DEFAULT NOW(),

    cancelado_em TIMESTAMPTZ,

    cancelado_por UUID
        REFERENCES public.administradores(id)
        ON DELETE RESTRICT,

    motivo_cancelamento TEXT,

    CONSTRAINT mensalidade_valor_positivo
        CHECK (
            valor > 0
            AND valor <> 'NaN'::NUMERIC
        ),

    CONSTRAINT mensalidade_vigencia_primeiro_dia
        CHECK (
            isfinite(vigencia_inicio)
            AND EXTRACT(DAY FROM vigencia_inicio) = 1
        ),

    CONSTRAINT mensalidade_cancelamento_consistente
        CHECK (
            (
                cancelado_em IS NULL
                AND cancelado_por IS NULL
                AND motivo_cancelamento IS NULL
            )
            OR
            (
                cancelado_em IS NOT NULL
                AND cancelado_por IS NOT NULL
                AND motivo_cancelamento IS NOT NULL
                AND btrim(motivo_cancelamento) <> ''
            )
        )
);

CREATE UNIQUE INDEX idx_mensalidade_vigencia_unica
ON public.historico_valores_mensalidades (
    vigencia_inicio
)
WHERE cancelado_em IS NULL;

ALTER TABLE public.historico_valores_mensalidades
ENABLE ROW LEVEL SECURITY;

REVOKE ALL
ON TABLE public.historico_valores_mensalidades
FROM PUBLIC, anon, authenticated;

GRANT SELECT
ON TABLE public.historico_valores_mensalidades
TO authenticated;

CREATE POLICY historico_valores_mensalidades_consultar
ON public.historico_valores_mensalidades
FOR SELECT
TO authenticated
USING (public.eh_administrador());

COMMIT;