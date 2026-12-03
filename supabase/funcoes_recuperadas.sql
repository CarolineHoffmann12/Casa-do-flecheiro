-- Definicoes exportadas do Supabase. Cópia de referência; não executar isoladamente.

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
