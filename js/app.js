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
function cadastrar(){
let nome = document.getElementById("nome").value;
let nascimento = document.getElementById("nascimento").value;
let telefone = document.getElementById("telefone").value;

let batizado = document.querySelector('input[name="batizado"]:checked');
let batismoInput = document.getElementById("batismo");
let batismo = batismoInput ? batismoInput.value : "";
if(batizado && batizado.value === "sim"){
    batismo = document.getElementById("batismo").value;
}

let msg = document.getElementById("msg");

if(!nome || !telefone){
msg.innerText = "Preencha os campos!";
return;
}

let membro = {
nome,
nascimento,
telefone,
batismo,
frequencia: 0,
financeiro: 0
};

if(editando !== null){
membros[editando] = membro;
editando = null;
}else{
membros.push(membro);
}

salvar();
msg.innerText = "Salvo com sucesso!";

// limpar campos
document.getElementById("nome").value = "";
document.getElementById("nascimento").value = "";
document.getElementById("telefone").value = "";
document.getElementById("batismo").value = "";

document.querySelectorAll('input[name="batizado"]').forEach(r => r.checked = false);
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

