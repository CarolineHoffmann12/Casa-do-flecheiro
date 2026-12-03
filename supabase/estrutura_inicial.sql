-- Casa do Flecheiro: estrutura inicial reconstruida dos CSVs.

-- Somente para projeto Supabase separado e vazio; nao executar no projeto atual.

-- Sem dados, credenciais, configuracoes de Auth ou objetos gerenciados pela plataforma.

BEGIN;

SET LOCAL search_path = public, pg_catalog;

CREATE TABLE public.administradores (
    id uuid NOT NULL,
    nome text NOT NULL,
    ativo boolean DEFAULT true NOT NULL,
    criado_em timestamp with time zone DEFAULT now() NOT NULL
);

ALTER TABLE public.administradores ENABLE ROW LEVEL SECURITY;

REVOKE ALL ON TABLE public.administradores FROM PUBLIC, anon, authenticated;

CREATE TABLE public.categorias_encontros (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    nome text NOT NULL,
    ativo boolean DEFAULT true NOT NULL,
    criado_em timestamp with time zone DEFAULT now() NOT NULL
);

ALTER TABLE public.categorias_encontros ENABLE ROW LEVEL SECURITY;

REVOKE ALL ON TABLE public.categorias_encontros FROM PUBLIC, anon, authenticated;

CREATE TABLE public.configuracoes (
    id integer DEFAULT 1 NOT NULL,
    data_inicio_controle date NOT NULL,
    criado_em timestamp with time zone DEFAULT now() NOT NULL
);

ALTER TABLE public.configuracoes ENABLE ROW LEVEL SECURITY;

REVOKE ALL ON TABLE public.configuracoes FROM PUBLIC, anon, authenticated;

CREATE TABLE public.encontros (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    categoria_id uuid NOT NULL,
    data date NOT NULL,
    descricao text,
    criado_em timestamp with time zone DEFAULT now() NOT NULL,
    administrador_id uuid DEFAULT auth.uid(),
    solicitacao_id uuid DEFAULT gen_random_uuid() NOT NULL,
    dados_solicitacao jsonb
);

ALTER TABLE public.encontros ENABLE ROW LEVEL SECURITY;

REVOKE ALL ON TABLE public.encontros FROM PUBLIC, anon, authenticated;

CREATE TABLE public.frequencias (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    encontro_id uuid NOT NULL,
    membro_id uuid NOT NULL,
    presente boolean DEFAULT false NOT NULL,
    criado_em timestamp with time zone DEFAULT now() NOT NULL,
    administrador_id uuid DEFAULT auth.uid()
);

ALTER TABLE public.frequencias ENABLE ROW LEVEL SECURITY;

REVOKE ALL ON TABLE public.frequencias FROM PUBLIC, anon, authenticated;

CREATE TABLE public.historico_acoes (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    administrador_id uuid NOT NULL,
    tabela_afetada text NOT NULL,
    registro_id uuid NOT NULL,
    acao text NOT NULL,
    dados_anteriores jsonb,
    dados_novos jsonb,
    motivo text,
    criado_em timestamp with time zone DEFAULT now() NOT NULL
);

ALTER TABLE public.historico_acoes ENABLE ROW LEVEL SECURITY;

REVOKE ALL ON TABLE public.historico_acoes FROM PUBLIC, anon, authenticated;

CREATE TABLE public.historico_situacao_membros (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    membro_id uuid NOT NULL,
    situacao text NOT NULL,
    data_alteracao timestamp with time zone DEFAULT now() NOT NULL,
    administrador_id uuid,
    ordem_registro bigint GENERATED ALWAYS AS IDENTITY NOT NULL,
    data_efetiva date DEFAULT ((now() AT TIME ZONE 'America/Sao_Paulo'::text))::date NOT NULL
);

ALTER TABLE public.historico_situacao_membros ENABLE ROW LEVEL SECURITY;

REVOKE ALL ON TABLE public.historico_situacao_membros FROM PUBLIC, anon, authenticated;

CREATE TABLE public.membros (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    nome text NOT NULL,
    data_nascimento date NOT NULL,
    telefone text,
    batizado boolean DEFAULT false NOT NULL,
    data_batismo date,
    data_cadastro timestamp with time zone DEFAULT now() NOT NULL,
    situacao text DEFAULT 'ativo'::text NOT NULL,
    data_entrada date
);

ALTER TABLE public.membros ENABLE ROW LEVEL SECURITY;

REVOKE ALL ON TABLE public.membros FROM PUBLIC, anon, authenticated;

CREATE TABLE public.obrigacoes (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    membro_id uuid NOT NULL,
    data date NOT NULL,
    tipo text NOT NULL,
    descricao text,
    criado_em timestamp with time zone DEFAULT now() NOT NULL,
    administrador_id uuid DEFAULT auth.uid()
);

ALTER TABLE public.obrigacoes ENABLE ROW LEVEL SECURITY;

REVOKE ALL ON TABLE public.obrigacoes FROM PUBLIC, anon, authenticated;

ALTER TABLE public.administradores ADD CONSTRAINT administradores_pkey PRIMARY KEY (id);

ALTER TABLE public.categorias_encontros ADD CONSTRAINT categorias_encontros_nome_check CHECK ((btrim(nome) <> ''::text));

ALTER TABLE public.categorias_encontros ADD CONSTRAINT categorias_encontros_nome_key UNIQUE (nome);

ALTER TABLE public.categorias_encontros ADD CONSTRAINT categorias_encontros_pkey PRIMARY KEY (id);

ALTER TABLE public.configuracoes ADD CONSTRAINT configuracoes_id_check CHECK ((id = 1));

ALTER TABLE public.configuracoes ADD CONSTRAINT configuracoes_pkey PRIMARY KEY (id);

ALTER TABLE public.encontros ADD CONSTRAINT encontros_pkey PRIMARY KEY (id);

ALTER TABLE public.encontros ADD CONSTRAINT encontros_solicitacao_unica UNIQUE (solicitacao_id);

ALTER TABLE public.frequencias ADD CONSTRAINT frequencia_unica UNIQUE (encontro_id, membro_id);

ALTER TABLE public.frequencias ADD CONSTRAINT frequencias_pkey PRIMARY KEY (id);

ALTER TABLE public.historico_acoes ADD CONSTRAINT historico_acoes_acao_check CHECK ((acao = ANY (ARRAY['criacao'::text, 'atualizacao'::text, 'cancelamento'::text, 'inativacao'::text, 'reativacao'::text])));

ALTER TABLE public.historico_acoes ADD CONSTRAINT historico_acoes_pkey PRIMARY KEY (id);

ALTER TABLE public.historico_acoes ADD CONSTRAINT historico_acoes_tabela_afetada_check CHECK ((btrim(tabela_afetada) <> ''::text));

ALTER TABLE public.historico_acoes ADD CONSTRAINT historico_motivo_obrigatorio CHECK (((acao <> 'cancelamento'::text) OR ((motivo IS NOT NULL) AND (btrim(motivo) <> ''::text))));

ALTER TABLE public.historico_situacao_membros ADD CONSTRAINT historico_ordem_unica UNIQUE (ordem_registro);

ALTER TABLE public.historico_situacao_membros ADD CONSTRAINT historico_situacao_membros_pkey PRIMARY KEY (id);

ALTER TABLE public.historico_situacao_membros ADD CONSTRAINT historico_situacao_membros_situacao_check CHECK ((situacao = ANY (ARRAY['ativo'::text, 'inativo'::text])));

ALTER TABLE public.membros ADD CONSTRAINT data_batismo_obrigatoria CHECK ((((batizado = true) AND (data_batismo IS NOT NULL)) OR ((batizado = false) AND (data_batismo IS NULL))));

ALTER TABLE public.membros ADD CONSTRAINT membros_pkey PRIMARY KEY (id);

ALTER TABLE public.membros ADD CONSTRAINT membros_situacao_check CHECK ((situacao = ANY (ARRAY['ativo'::text, 'inativo'::text])));

ALTER TABLE public.obrigacoes ADD CONSTRAINT obrigacoes_pkey PRIMARY KEY (id);

ALTER TABLE public.obrigacoes ADD CONSTRAINT obrigacoes_tipo_check CHECK ((btrim(tipo) <> ''::text));

ALTER TABLE public.administradores ADD CONSTRAINT administradores_id_fkey FOREIGN KEY (id) REFERENCES auth.users(id) ON DELETE RESTRICT;

ALTER TABLE public.encontros ADD CONSTRAINT encontros_administrador_id_fkey FOREIGN KEY (administrador_id) REFERENCES administradores(id) ON DELETE RESTRICT;

ALTER TABLE public.encontros ADD CONSTRAINT encontros_categoria_id_fkey FOREIGN KEY (categoria_id) REFERENCES categorias_encontros(id) ON DELETE RESTRICT;

ALTER TABLE public.frequencias ADD CONSTRAINT frequencias_administrador_id_fkey FOREIGN KEY (administrador_id) REFERENCES administradores(id) ON DELETE RESTRICT;

ALTER TABLE public.frequencias ADD CONSTRAINT frequencias_encontro_id_fkey FOREIGN KEY (encontro_id) REFERENCES encontros(id) ON DELETE RESTRICT;

ALTER TABLE public.frequencias ADD CONSTRAINT frequencias_membro_id_fkey FOREIGN KEY (membro_id) REFERENCES membros(id) ON DELETE RESTRICT;

ALTER TABLE public.historico_acoes ADD CONSTRAINT historico_acoes_administrador_id_fkey FOREIGN KEY (administrador_id) REFERENCES administradores(id) ON DELETE RESTRICT;

ALTER TABLE public.historico_situacao_membros ADD CONSTRAINT historico_situacao_membros_administrador_id_fkey FOREIGN KEY (administrador_id) REFERENCES administradores(id) ON DELETE RESTRICT;

ALTER TABLE public.historico_situacao_membros ADD CONSTRAINT historico_situacao_membros_membro_id_fkey FOREIGN KEY (membro_id) REFERENCES membros(id) ON DELETE RESTRICT;

ALTER TABLE public.obrigacoes ADD CONSTRAINT obrigacoes_administrador_id_fkey FOREIGN KEY (administrador_id) REFERENCES administradores(id) ON DELETE RESTRICT;

ALTER TABLE public.obrigacoes ADD CONSTRAINT obrigacoes_membro_id_fkey FOREIGN KEY (membro_id) REFERENCES membros(id) ON DELETE RESTRICT;

CREATE INDEX idx_historico_acoes_administrador ON public.historico_acoes USING btree (administrador_id);

CREATE INDEX idx_historico_acoes_data ON public.historico_acoes USING btree (criado_em DESC);

CREATE INDEX idx_historico_acoes_registro ON public.historico_acoes USING btree (tabela_afetada, registro_id);

CREATE OR REPLACE FUNCTION public.eh_administrador()
 RETURNS boolean
 LANGUAGE sql
 STABLE SECURITY DEFINER
 SET search_path TO ''
AS $function$
    SELECT EXISTS (
        SELECT 1
        FROM public.administradores
        WHERE id = auth.uid()
        AND ativo = TRUE
    );
$function$;

REVOKE ALL ON FUNCTION public.eh_administrador() FROM PUBLIC, anon, authenticated;

GRANT EXECUTE ON FUNCTION public.eh_administrador() TO authenticated;

CREATE OR REPLACE FUNCTION public.membros_elegiveis_encontro(p_data date)
 RETURNS TABLE(membro_id uuid, nome text)
 LANGUAGE plpgsql
 STABLE SECURITY DEFINER
 SET search_path TO ''
AS $function$
DECLARE
    v_inicio DATE;
BEGIN

    IF NOT public.eh_administrador() THEN
        RAISE EXCEPTION 'Acesso nao autorizado'
        USING ERRCODE = '42501';
    END IF;

    SELECT c.data_inicio_controle
    INTO v_inicio
    FROM public.configuracoes c
    WHERE c.id = 1;

    IF v_inicio IS NULL THEN
        RAISE EXCEPTION
            'Data de inicio do controle nao configurada';
    END IF;

    IF p_data IS NULL THEN
        RAISE EXCEPTION 'Informe a data do encontro';
    END IF;

    IF p_data < v_inicio THEN
        RAISE EXCEPTION
            'Encontro anterior ao inicio do controle';
    END IF;

    IF p_data > (
        NOW() AT TIME ZONE 'America/Sao_Paulo'
    )::DATE THEN
        RAISE EXCEPTION
            'Nao e permitido registrar frequencia futura';
    END IF;

    RETURN QUERY
    SELECT
        m.id,
        m.nome
    FROM public.membros m

    JOIN LATERAL (
        SELECT h.situacao
        FROM public.historico_situacao_membros h
        WHERE h.membro_id = m.id
        AND h.data_efetiva <= p_data
        ORDER BY
            h.data_efetiva DESC,
            h.ordem_registro DESC
        LIMIT 1
    ) AS ultima_situacao ON TRUE

    WHERE ultima_situacao.situacao = 'ativo'

    AND (
        m.data_entrada IS NULL
        OR m.data_entrada <= p_data
    )

    ORDER BY m.nome, m.id;

END;
$function$;

REVOKE ALL ON FUNCTION public.membros_elegiveis_encontro(date) FROM PUBLIC, anon, authenticated;

GRANT EXECUTE ON FUNCTION public.membros_elegiveis_encontro(date) TO authenticated;

CREATE OR REPLACE FUNCTION public.registrar_chamada(p_categoria_id uuid, p_data date, p_descricao text, p_presentes uuid[], p_solicitacao_id uuid, p_lista_elegiveis uuid[])
 RETURNS uuid
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO ''
AS $function$
DECLARE
    v_encontro_id UUID;
    v_elegiveis UUID[];
    v_lista_informada UUID[];
    v_dados_solicitacao JSONB;
    v_dados_existentes JSONB;
BEGIN

    IF NOT public.eh_administrador() THEN
        RAISE EXCEPTION 'Acesso nao autorizado'
        USING ERRCODE = '42501';
    END IF;

    IF p_solicitacao_id IS NULL THEN
        RAISE EXCEPTION
            'Informe o identificador da solicitacao';
    END IF;

    IF p_presentes IS NULL THEN
        RAISE EXCEPTION
            'Informe a lista de presentes';
    END IF;

    IF p_lista_elegiveis IS NULL THEN
        RAISE EXCEPTION
            'Informe a lista de membros elegiveis';
    END IF;

    IF EXISTS (
        SELECT 1
        FROM unnest(p_presentes) AS p(id)
        WHERE p.id IS NULL
    ) THEN
        RAISE EXCEPTION
            'A lista possui membros nao elegiveis';
    END IF;

    IF cardinality(p_presentes) <> (
        SELECT COUNT(DISTINCT p.id)
        FROM unnest(p_presentes) AS p(id)
    ) THEN
        RAISE EXCEPTION
            'A lista possui membros duplicados';
    END IF;

    IF cardinality(p_lista_elegiveis) <> (
        SELECT COUNT(DISTINCT p.id)
        FROM unnest(p_lista_elegiveis) AS p(id)
    ) THEN
        RAISE EXCEPTION
            'Lista de membros elegiveis invalida';
    END IF;

    SELECT ARRAY(
        SELECT p.id
        FROM unnest(p_lista_elegiveis) AS p(id)
        ORDER BY p.id
    )
    INTO v_lista_informada;

    v_dados_solicitacao := jsonb_build_object(
        'categoria_id', p_categoria_id,
        'data', p_data,
        'descricao', p_descricao,
        'administrador_id', auth.uid(),
        'presentes', ARRAY(
            SELECT p.id
            FROM unnest(p_presentes) AS p(id)
            ORDER BY p.id
        ),
        'lista_elegiveis', v_lista_informada
    );

    PERFORM pg_advisory_xact_lock(
        hashtextextended(
            p_solicitacao_id::TEXT,
            0
        )
    );

    SELECT
        e.id,
        e.dados_solicitacao
    INTO
        v_encontro_id,
        v_dados_existentes
    FROM public.encontros e
    WHERE e.solicitacao_id = p_solicitacao_id;

    IF FOUND THEN

        IF v_dados_existentes IS DISTINCT FROM
           v_dados_solicitacao THEN
            RAISE EXCEPTION
                'Solicitacao ja utilizada com dados diferentes';
        END IF;

        RETURN v_encontro_id;

    END IF;

    IF NOT EXISTS (
        SELECT 1
        FROM public.categorias_encontros
        WHERE id = p_categoria_id
          AND ativo = TRUE
    ) THEN
        RAISE EXCEPTION
            'Categoria invalida ou inativa';
    END IF;

    LOCK TABLE public.membros,
        public.historico_situacao_membros
    IN SHARE MODE;

    SELECT ARRAY(
        SELECT e.membro_id
        FROM public.membros_elegiveis_encontro(p_data) e
        ORDER BY e.membro_id
    )
    INTO v_elegiveis;

    IF v_lista_informada IS DISTINCT FROM
       v_elegiveis THEN
        RAISE EXCEPTION
            'A lista de membros foi alterada. Atualize a chamada';
    END IF;

    IF cardinality(v_elegiveis) = 0 THEN
        RAISE EXCEPTION
            'Nenhum membro elegivel para a chamada';
    END IF;

    IF EXISTS (
        SELECT 1
        FROM unnest(p_presentes) AS p(id)
        WHERE NOT (p.id = ANY(v_elegiveis))
    ) THEN
        RAISE EXCEPTION
            'A lista possui membros nao elegiveis';
    END IF;

    INSERT INTO public.encontros (
        categoria_id,
        data,
        descricao,
        administrador_id,
        solicitacao_id,
        dados_solicitacao
    )
    VALUES (
        p_categoria_id,
        p_data,
        p_descricao,
        auth.uid(),
        p_solicitacao_id,
        v_dados_solicitacao
    )
    RETURNING id INTO v_encontro_id;

    INSERT INTO public.frequencias (
        encontro_id,
        membro_id,
        presente,
        administrador_id
    )
    SELECT
        v_encontro_id,
        e.id,
        e.id = ANY(p_presentes),
        auth.uid()
    FROM unnest(v_elegiveis) AS e(id);

    RETURN v_encontro_id;

END;
$function$;

REVOKE ALL ON FUNCTION public.registrar_chamada(uuid,date,text,uuid[],uuid,uuid[]) FROM PUBLIC, anon, authenticated;

GRANT EXECUTE ON FUNCTION public.registrar_chamada(uuid,date,text,uuid[],uuid,uuid[]) TO authenticated;

CREATE OR REPLACE FUNCTION public.registrar_historico_situacao()
 RETURNS trigger
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO ''
AS $function$
BEGIN
    IF TG_OP = 'UPDATE' THEN
        IF OLD.situacao IS NOT DISTINCT FROM NEW.situacao THEN
            RETURN NEW;
        END IF;
    END IF;

    INSERT INTO public.historico_situacao_membros (
        membro_id,
        situacao,
        administrador_id
    )
    VALUES (
        NEW.id,
        NEW.situacao,
        auth.uid()
    );

    RETURN NEW;
END;
$function$;

REVOKE ALL ON FUNCTION public.registrar_historico_situacao() FROM PUBLIC, anon, authenticated;

CREATE TRIGGER trg_historico_situacao AFTER INSERT OR UPDATE OF situacao ON public.membros FOR EACH ROW EXECUTE FUNCTION registrar_historico_situacao();

CREATE POLICY categorias_encontros_consultar ON public.categorias_encontros AS PERMISSIVE FOR SELECT TO authenticated USING (public.eh_administrador());

CREATE POLICY configuracoes_consultar ON public.configuracoes AS PERMISSIVE FOR SELECT TO authenticated USING (public.eh_administrador());

CREATE POLICY encontros_atualizar ON public.encontros AS PERMISSIVE FOR UPDATE TO authenticated USING (public.eh_administrador()) WITH CHECK (public.eh_administrador());

CREATE POLICY encontros_consultar ON public.encontros AS PERMISSIVE FOR SELECT TO authenticated USING (public.eh_administrador());

CREATE POLICY frequencias_atualizar ON public.frequencias AS PERMISSIVE FOR UPDATE TO authenticated USING (public.eh_administrador()) WITH CHECK (public.eh_administrador());

CREATE POLICY frequencias_consultar ON public.frequencias AS PERMISSIVE FOR SELECT TO authenticated USING (public.eh_administrador());

CREATE POLICY historico_acoes_consultar ON public.historico_acoes AS PERMISSIVE FOR SELECT TO authenticated USING (public.eh_administrador());

CREATE POLICY historico_situacao_consultar ON public.historico_situacao_membros AS PERMISSIVE FOR SELECT TO authenticated USING (public.eh_administrador());

CREATE POLICY membros_atualizar ON public.membros AS PERMISSIVE FOR UPDATE TO authenticated USING (public.eh_administrador()) WITH CHECK (public.eh_administrador());

CREATE POLICY membros_cadastrar ON public.membros AS PERMISSIVE FOR INSERT TO authenticated WITH CHECK (public.eh_administrador());

CREATE POLICY membros_consultar ON public.membros AS PERMISSIVE FOR SELECT TO authenticated USING (public.eh_administrador());

CREATE POLICY obrigacoes_atualizar ON public.obrigacoes AS PERMISSIVE FOR UPDATE TO authenticated USING (public.eh_administrador()) WITH CHECK (public.eh_administrador());

CREATE POLICY obrigacoes_cadastrar ON public.obrigacoes AS PERMISSIVE FOR INSERT TO authenticated WITH CHECK ((public.eh_administrador() AND (administrador_id = auth.uid())));

CREATE POLICY obrigacoes_consultar ON public.obrigacoes AS PERMISSIVE FOR SELECT TO authenticated USING (public.eh_administrador());

GRANT SELECT ON TABLE public.categorias_encontros TO authenticated;

GRANT SELECT ON TABLE public.configuracoes TO authenticated;

GRANT SELECT ON TABLE public.encontros TO authenticated;

GRANT UPDATE (descricao) ON TABLE public.encontros TO authenticated;

GRANT SELECT ON TABLE public.frequencias TO authenticated;

GRANT UPDATE (presente) ON TABLE public.frequencias TO authenticated;

GRANT SELECT ON TABLE public.historico_acoes TO authenticated;

GRANT SELECT ON TABLE public.historico_situacao_membros TO authenticated;

GRANT INSERT ON TABLE public.membros TO authenticated;

GRANT SELECT ON TABLE public.membros TO authenticated;

GRANT UPDATE ON TABLE public.membros TO authenticated;

GRANT INSERT (data, descricao, membro_id, tipo) ON TABLE public.obrigacoes TO authenticated;

GRANT SELECT ON TABLE public.obrigacoes TO authenticated;

GRANT UPDATE (data, descricao, tipo) ON TABLE public.obrigacoes TO authenticated;

COMMIT;

