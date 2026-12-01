// LOGIN

function entrar(){
let u = document.getElementById("user").value;
let s = document.getElementById("senha").value;

if(u === "admin" && s === "1234"){
document.getElementById("login").style.display = "none";
document.getElementById("sistema").style.display = "block";
}else{
document.getElementById("erro").innerText = "Usuário ou senha incorretos";
}
}

function logout(){
location.reload();
}

// SISTEMA
let membros = JSON.parse(localStorage.getItem("membros")) || [];

// Garante que todos os membros tenham um ID único
let houveMigracao = false;

membros.forEach(membro => {
    if (!membro.id) {
        membro.id = crypto.randomUUID();
        houveMigracao = true;
    }
});

// Salva os IDs adicionados
if (houveMigracao) {
    localStorage.setItem("membros", JSON.stringify(membros));
}

let editando = null;

function salvar(){
localStorage.setItem("membros", JSON.stringify(membros));
}

function mostrar(secao){
document.querySelectorAll(".section").forEach(s => s.style.display="none");
document.getElementById(secao).style.display="block";
}

// MOSTRAR / OCULTAR BATISMO
function mostrarBatismo(mostrar){
    let campo = document.getElementById("campoBatismo");

    if(mostrar){
        campo.style.display = "block";
    }else{
        campo.style.display = "none";
        document.getElementById("batismo").value = "";
    }
}

// CADASTRAR / EDITAR

// CADASTRAR / EDITAR
function cadastrar() {
    let nome = document.getElementById("nome").value;
    let nascimento = document.getElementById("nascimento").value;
    let telefone = document.getElementById("telefone").value;

    let batizado = document.querySelector(
        'input[name="batizado"]:checked'
    );

    let batismoInput = document.getElementById("batismo");
    let batismo = batismoInput ? batismoInput.value : "";

    let msg = document.getElementById("msg");

    if (!nome || !telefone) {
        msg.innerText = "Preencha os campos!";
        return;
    }

    let membro = {
        id: (editando !== null && membros[editando].id)
            ? membros[editando].id
            : crypto.randomUUID(),
        nome,
        nascimento,
        telefone,
        batismo,
        frequencia: editando !== null
            ? membros[editando].frequencia || 0
            : 0,
        financeiro: editando !== null
            ? membros[editando].financeiro || 0
            : 0
    };

    if (editando !== null) {
        membros[editando] = membro;
        editando = null;
    } else {
        membros.push(membro);
    }

    salvar();
    msg.innerText = "Salvo com sucesso!";

    // Limpar campos
    document.getElementById("nome").value = "";
    document.getElementById("nascimento").value = "";
    document.getElementById("telefone").value = "";
    document.getElementById("batismo").value = "";

    document.querySelectorAll(
        'input[name="batizado"]'
    ).forEach(r => r.checked = false);

    document.getElementById("campoBatismo").style.display = "none";

    listar();
}


// LISTAR
function listar(){
let lista = document.getElementById("lista");
lista.innerHTML = "";
if(membros.length === 0){
lista.innerHTML = "<li>Nenhum membro cadastrado.</li>";
return;
}

membros.forEach((m, i) => {
lista.innerHTML += `
<li>
<strong>${m.nome}</strong><br>
Tel: ${m.telefone}<br>
Frequência: ${m.frequencia} | R$ ${m.financeiro.toFixed(2)}<br>

<button onclick="editar(${i})">Editar</button>
<button onclick="excluir(${i})">Excluir</button>
<button onclick="addFrequencia(${i})">+Freq</button>
<button onclick="addFinanceiro(${i})">+R$</button>
</li>
`;
});
}

// EDITAR
function editar(i){
let m = membros[i];

document.getElementById("nome").value = m.nome;
document.getElementById("nascimento").value = m.nascimento;
document.getElementById("telefone").value = m.telefone;

if(m.batismo){
    document.querySelector('input[value="sim"]').checked = true;
    mostrarBatismo();
    document.getElementById("batismo").value = m.batismo;
}else{
    document.querySelector('input[value="nao"]').checked = true;
    ocultarBatismo();
}

editando = i;
mostrar("cadastro");
}

// EXCLUIR
function excluir(i){
if(confirm("Excluir membro?")){
membros.splice(i,1);
salvar();
listar();
}
}

// FREQUÊNCIA
function addFrequencia(i){
membros[i].frequencia++;
salvar();
listar();
}

// FINANCEIRO
function addFinanceiro(i){
let v = prompt("Digite o valor:");
if(v){
membros[i].financeiro += parseFloat(v);
salvar();
listar();
}
}

// BUSCAR
function buscar(){
let termo = document.getElementById("busca").value.toLowerCase();
let resultado = document.getElementById("resultado");

let encontrados = membros.filter(m => m.nome.toLowerCase().includes(termo));

if(encontrados.length === 0){
resultado.innerHTML = "Nenhum encontrado";
return;
}

let html = "";
encontrados.forEach(m => {
html += `<p><strong>${m.nome}</strong> - ${m.telefone}</p>`;
});

resultado.innerHTML = html;
}

 // FREQUÊNCIA COLETIVA

function carregarListaFrequencia() {
    const lista = document.getElementById("listaFrequencia");

    lista.innerHTML = "";

    if (membros.length === 0) {
        lista.innerHTML = "<p>Nenhum membro cadastrado.</p>";
        return;
    }

    membros.forEach(membro => {
        const item = document.createElement("label");

        item.className = "membro-frequencia";

        item.innerHTML = `
            <input
                type="checkbox"
                class="presenca"
                value="${membro.id}"
            >
            <span>${membro.nome}</span>
        `;

        lista.appendChild(item);
    });
}
 
function confirmarChamada() {
    const data = document.getElementById("dataEncontro").value;
    const descricao = document.getElementById("descricaoEncontro").value.trim();
    const mensagem = document.getElementById("msgFrequencia");

    const membrosCadastrados = CasaData.listarMembros();

    if (!data) {
        mensagem.innerText = "Informe a data do encontro.";
        return;
    }

    if (membrosCadastrados.length === 0) {
        mensagem.innerText = "Nenhum membro cadastrado.";
        return;
    }

    const presentesIds = Array.from(
        document.querySelectorAll(".presenca:checked")
    ).map(input => input.value);

    try {
        const encontro = CasaData.salvarEncontro({
            data: data,
            descricao: descricao
        });

        CasaData.salvarChamada(encontro.id, presentesIds);

        mensagem.innerText = "Chamada registrada com sucesso!";

        document.getElementById("dataEncontro").value = "";
        document.getElementById("descricaoEncontro").value = "";

        carregarListaFrequencia();

    } catch (erro) {
        mensagem.innerText = "Erro ao registrar chamada: " + erro.message;
    }
}
