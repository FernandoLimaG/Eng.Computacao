local Entrada = require("modules.menu.Entrada")

local Seletores = {}

-- Método auxiliar
local function selecionar(titulo,opcoes)
    print("===== " .. titulo .. " =====")

    for i,opcao in ipairs(opcoes) do
        print(i .. ". " .. opcao)
    end

    print("0. Sair")

    return Entrada.ler_int("Escolha: ") or 0
end

-- Menu Principal
function Seletores.menu_principal()
    return selecionar("Menu Principal",{
        "Estruturas Lineares",
        "Estruturas Flexíveis",
        "Árvores",
        "Tabelas Hash",
        "Ordenação"
    })
end

-- Métodos Gerais
function Seletores.menu_metodos()
    return selecionar("Menu Métodos",{
        "Inserir",
        "Remover",
        "Pesquisar",
        "Imprimir"
    })
end

-- Métodos Lista
function Seletores.menu_listas()
    return selecionar("Menu Métodos Lista",{
        "Inserir Inicio",
        "Inserir Fim",
        "Inserir em posicao",
        "Remover Inicio",
        "Remover Fim",
        "Remover em posicao",
        "Pesquisar",
        "Imprimir"
    })
end

-- Estruturas Lineares
function Seletores.menu_lineares()
    return selecionar("Estruturas Lineares",{
        "Pilha Linear",
        "Fila Linear",
        "Lista Linear"
    })
end

-- Estruturas Flexíveis
function Seletores.menu_flexiveis()
    return selecionar("Estruturas Flexíveis",{
        "Pilha Flexível",
        "Fila Flexível",
        "Lista Flexível",
        "Lista Duplamente Encadeada"
    })
end

-- Árvores
function Seletores.menu_arvores()
    return selecionar("Árvores",{
        "ABP",
        "AVL",
        "Bicolor",
        "2-3-4",
        "Trie"
    })
end

-- Tabelas Hash
function Seletores.menu_tabelas()
    return selecionar("Tabelas Hash",{
        "Hash com reserva",
        "Hash com rehash",
        "Hash indireta com Lista simples"
    })
end

-- Ordenação
function Seletores.menu_ordenacao()
    return selecionar("Menu Métodos Ordenação",{
        "Bubble Sort",
        "Selection Sort",
        "Insertion Sort",
        "Heap Sort",
        "Merge Sort",
        "Quick Sort"
    })
end

return Seletores
