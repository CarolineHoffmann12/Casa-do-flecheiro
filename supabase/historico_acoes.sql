BEGIN;

CREATE TABLE public.historico_acoes (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),

    administrador_id UUID NOT NULL
        REFERENCES public.administradores(id)
        ON DELETE RESTRICT,

    tabela_afetada TEXT NOT NULL
        CHECK (btrim(tabela_afetada) <> ''),

    registro_id UUID NOT NULL,

    acao TEXT NOT NULL
        CHECK (
            acao IN (
                'criacao',
                'atualizacao',
                'cancelamento',
                'inativacao',
                'reativacao'
            )
        ),

    dados_anteriores JSONB,

    dados_novos JSONB,

    motivo TEXT,

    criado_em TIMESTAMPTZ NOT NULL DEFAULT NOW(),

    CONSTRAINT historico_motivo_obrigatorio
        CHECK (
            acao <> 'cancelamento'
            OR (
                motivo IS NOT NULL
                AND btrim(motivo) <> ''
            )
        )
);

ALTER TABLE public.historico_acoes
ENABLE ROW LEVEL SECURITY;

REVOKE ALL
ON TABLE public.historico_acoes
FROM PUBLIC, anon, authenticated;

GRANT SELECT
ON TABLE public.historico_acoes
TO authenticated;

CREATE POLICY historico_acoes_consultar
ON public.historico_acoes
FOR SELECT
TO authenticated
USING (public.eh_administrador());

CREATE INDEX idx_historico_acoes_registro
ON public.historico_acoes (
    tabela_afetada,
    registro_id
);

CREATE INDEX idx_historico_acoes_administrador
ON public.historico_acoes (
    administrador_id
);

CREATE INDEX idx_historico_acoes_data
ON public.historico_acoes (
    criado_em DESC
);

COMMIT;