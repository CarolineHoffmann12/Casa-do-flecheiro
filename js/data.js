
// Casa do Flecheiro - Camada de dados

(function () {
    const CHAVES = {
        membros: "casa_flecheiro_v2_membros",
        encontros: "casa_flecheiro_v2_encontros",
        frequencias: "casa_flecheiro_v2_frequencias",
        financeiro: "casa_flecheiro_v2_financeiro"
    };

    // Lê os dados salvos no navegador
    function lerDados(chave) {
        try {
            const dados = localStorage.getItem(chave);
            return dados ? JSON.parse(dados) : [];
        } catch (erro) {
            console.error("Erro ao ler dados:", erro);
            return [];
        }
    }

    // Salva os dados no navegador
    function salvarDados(chave, dados) {
        localStorage.setItem(chave, JSON.stringify(dados));
    }

    // Gera um identificador único
    function gerarId() {
        if (crypto.randomUUID) {
            return crypto.randomUUID();
        }

        return Date.now().toString(36) +
            Math.random().toString(36).substring(2);
    }

    // Disponibiliza as funções para o restante do sistema
    window.CasaData = {
        listarMembros() {
            return lerDados(CHAVES.membros);
        },

        salvarMembro(membro) {
            const membros = lerDados(CHAVES.membros);

            const novoMembro = {
                ...membro,
                id: membro.id || gerarId()
            };

            const indice = membros.findIndex(
                item => item.id === novoMembro.id
            );

            if (indice >= 0) {
                membros[indice] = novoMembro;
            } else {
                membros.push(novoMembro);
            }

            salvarDados(CHAVES.membros, membros);
            return novoMembro;
        },

        excluirMembro(id) {
            const membros = lerDados(CHAVES.membros);
            const atualizados = membros.filter(
                membro => membro.id !== id
            );

            salvarDados(CHAVES.membros, atualizados);
        },

        listarEncontros() {
            return lerDados(CHAVES.encontros);
        },

        salvarEncontro(encontro) {
            const encontros = lerDados(CHAVES.encontros);

            const novoEncontro = {
                ...encontro,
                id: encontro.id || gerarId()
            };

            encontros.push(novoEncontro);
            salvarDados(CHAVES.encontros, encontros);

            return novoEncontro;
        },

        listarFrequencias() {
            return lerDados(CHAVES.frequencias);
        },

        listarLancamentos() {
            return lerDados(CHAVES.financeiro);
        },

        salvarLancamento(lancamento) {
            const lancamentos = lerDados(CHAVES.financeiro);

            const novoLancamento = {
                ...lancamento,
                id: lancamento.id || gerarId()
            };

            lancamentos.push(novoLancamento);
            salvarDados(CHAVES.financeiro, lancamentos);

            return novoLancamento;
        }
    };
})();
