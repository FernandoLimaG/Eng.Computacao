local Entrada = require("modules.menu.Entrada")
local Seletores = require("modules.menu.Seletores")
local Execucao = require("modules.menu.Execucao")

local Estruturas = {}

-- Métodos Auxiliares
local function ler_capacidade()
    local cap

    repeat
        cap = Entrada.ler_int("Capacidade da estrutura [min:3 - max:50 | sair:-1]: ")
        if cap ~= nil and cap ~= -1 then
            if cap < 3 or cap > 50 then
                print("Capacidade inválida\n")
            end
        end

    until cap == nil or cap == -1 or (cap >= 3 and cap <= 50)

    return cap
end

-- Estruturas Lineares
function Estruturas.lineares()
    local op = Seletores.menu_lineares()
    local estrutura,nome,tipo

    print()

    if op >= 1 and op <= 3 then
        local cap = ler_capacidade()

        if cap ~= nil and cap ~= -1 then

            if op == 1 then
                local PilhaLinear = require("modules.lineares.PilhaLinear")  
                estrutura = PilhaLinear.new(cap)
                nome = "Pilha Linear"
                tipo = "sequencial"

            elseif op == 2 then
                local FilaLinear = require("modules.lineares.FilaLinear")  
                estrutura = FilaLinear.new(cap)
                nome = "Fila Linear"
                tipo = "sequencial"

            elseif op == 3 then
                local ListaLinear = require("modules.lineares.ListaLinear")  
                estrutura = ListaLinear.new(cap)
                nome = "Lista Linear"
                tipo = "lista"
            end
        end

    elseif op ~= 0 then
        print("Opção inválida")
    end

    if estrutura ~= nil then
        print()
        Execucao.executar(estrutura,nome,tipo)
    end
end

-- Estruturas Flexíveis
function Estruturas.flexiveis()
    local op = Seletores.menu_flexiveis()
    local estrutura,nome,tipo

    print()

    if op == 1 then
        local PilhaFlexivel = require("modules.flexiveis.PilhaFlexivel")  
        estrutura = PilhaFlexivel.new()
        nome = "Pilha Flexível"
        tipo = "sequencial"

    elseif op == 2 then
        local FilaFlexivel = require("modules.flexiveis.FilaFlexivel") 

        estrutura = FilaFlexivel.new()
        nome = "Fila Flexível"
        tipo = "sequencial"

    elseif op == 3 then
        local ListaFlexivel = require("modules.flexiveis.ListaFlexivel") 
        estrutura = ListaFlexivel.new()
        nome = "Lista Flexível"
        tipo = "lista"

    elseif op == 4 then
        local ListaDupla = require("modules.flexiveis.ListaDupla") 
        estrutura = ListaDupla.new()
        nome = "Lista Duplamente Encadeada"
        tipo = "lista"

    elseif op ~= 0 then
        print("Opção inválida")
    end

    if estrutura ~= nil then
        Execucao.executar(estrutura,nome,tipo)
    end
end

-- Árvores
function Estruturas.arvores()
    local op = Seletores.menu_arvores()
    local estrutura,nome

    print()

    if op == 1 then
        local Abp = require("modules.arvores.Abp")  
        estrutura = Abp.new()
        nome = "Árvore ABP"

    elseif op == 2 then
        local Avl = require("modules.arvores.Avl")  
        estrutura = Avl.new()
        nome = "Árvore AVL"

    elseif op == 3 then
        local Bicolor = require("modules.arvores.Bicolor")  
        estrutura = Bicolor.new()
        nome = "Árvore Bicolor"

    elseif op == 4 then
        local Arvore234 = require("modules.arvores.Arvore234")  
        estrutura = Arvore234.new()
        nome = "Árvore 234"

    elseif op == 5 then
        local Trie = require("modules.arvores.Trie")
        estrutura = Trie.new()
        nome = "Árvore Trie"

    elseif op ~= 0 then
        print("Opção inválida")
    end

    if estrutura ~= nil then
        Execucao.executar(estrutura,nome,"arvore")
    end
end

-- Tabelas Hash
function Estruturas.tabelas()
    local op = Seletores.menu_tabelas()
    local estrutura,nome

    print()

    if op == 1 then
        local m = Entrada.ler_int("Capacidade da área PRINCIPAL da tabela: ")
        local r = Entrada.ler_int("Capacidade da área RESERVA da tabela: ")

        if m ~= nil and r ~= nil and m > 0 and r >= 0 then
            local Reserva = require("modules.tabelas.Reserva")
            estrutura = Reserva.new(m,r)
            nome = "Tabela Hash c/ Reserva"
        else
            print("Capacidade inválida")
        end

    elseif op == 2 then
        local tam = Entrada.ler_int("Capacidade da Tabela Hash: ")

        if tam ~= nil and tam > 0 then
            local Rehash = require("modules.tabelas.Rehash")
            estrutura = Rehash.new(tam)
            nome = "Tabelas Hash c/ Rehash"
        else
            print("Capacidade inválida")
        end

    elseif op == 3 then
        local tam = Entrada.ler_int("Capacidade da Tabela Hash: ")

        if tam ~= nil and tam > 0 then
            local Indireta = require("modules.tabelas.Indireta")
            estrutura = Indireta.new(tam)
            nome = "Tabelas Hash c/ Indireta"
        else
            print("Capacidade inválida")
        end

    elseif op ~= 0 then
        print("Opção inválida")
    end

    if estrutura ~= nil then
        Execucao.executar(estrutura,nome,"hash")
    end
end

-- Ordenação
function Estruturas.ordenacao()
    local ordem = require("modules.ordenacao.Ordenacao")
    local tam = Entrada.ler_int("Tamanho do vetor: ")

    if tam ~= nil and tam >= 3 then
        local vetor = {}

        for i=1,tam do
            vetor[i] = Entrada.ler_int("Elemento [" .. i .. "]: ")

            if vetor[i] == nil then
                error("Elemento inválido",0)
            end
        end

        print()
        Execucao.executar(ordem,"Ordenação","ordenacao",vetor)
    else
        print("Tamanho inválido")
    end
end

return Estruturas
