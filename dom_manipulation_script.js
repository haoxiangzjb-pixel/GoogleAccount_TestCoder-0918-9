// Script JavaScript que manipula o DOM para alterar o texto de um elemento
// Este script altera o texto de um elemento com ID específico

function alterarTextoElemento(idElemento, novoTexto) {
    // Procura o elemento pelo ID
    const elemento = document.getElementById(idElemento);
    
    // Verifica se o elemento existe
    if (elemento) {
        // Altera o texto do elemento
        elemento.textContent = novoTexto;
        console.log(`Texto do elemento com ID '${idElemento}' alterado para: ${novoTexto}`);
    } else {
        console.log(`Elemento com ID '${idElemento}' não encontrado.`);
    }
}

// Exemplo de uso
// Supondo que exista um elemento HTML com id="texto-alteravel"
alterarTextoElemento('texto-alteravel', 'Este é o novo texto definido pelo script!');

// Função para alterar texto de forma mais genérica
function alterarTextoPorSeletor(seletor, novoTexto) {
    const elementos = document.querySelectorAll(seletor);
    
    if (elementos.length > 0) {
        elementos.forEach((elemento, index) => {
            elemento.textContent = novoTexto + (elementos.length > 1 ? ` (elemento ${index + 1})` : '');
        });
        console.log(`${elementos.length} elemento(s) encontrado(s) e texto alterado.`);
    } else {
        console.log(`Nenhum elemento encontrado para o seletor: ${seletor}`);
    }
}

// Exemplo de uso com diferentes seletores
// alterarTextoPorSeletor('.classe-texto', 'Texto alterado por classe');
// alterarTextoPorSeletor('h1', 'Novo título');

// Exportar funções para uso em outros contextos (útil em ambientes Node com JSDOM)
if (typeof module !== 'undefined' && module.exports) {
    module.exports = { alterarTextoElemento, alterarTextoPorSeletor };
}