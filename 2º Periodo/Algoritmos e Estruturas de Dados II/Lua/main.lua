-- Funções de Menu (CLI)
local menu_metodos
local menu_arvores
local menu_tabelas
local menu_lineares
local menu_flexivel
local menu_principal
local pilha_linear
local arvore_abp

-- Leitura de entrada
local ler_int
local ler_float
local ler_double
local ler_string

-- Main: Seletor
local function main()
    local op

    while true do
        op = menu_principal()
        print()
        if op == 0 then
            break
        elseif op == 1 then
            menu_lineares()
        elseif op == 2 then
            print("INOP")
        elseif op == 3 then
            menu_arvores()
        else
            print("Opção inválida\n")
        end
    end
    print("FIM DO PROGRAMA")
end

ler_int = function(str)
    io.write(str)
    return tonumber(io.read())
end

ler_string = function(str)
    io.write(str)
    return io.read()
end

menu_principal = function()
    print("===== Menu Principal =====")
    io.write("1. Estruturas Lineares\n2. Estruturas Flexíveis\n3. Árvores\n4. Tabelas\n0. Sair\nEscolha: ")
    return tonumber(io.read())
end

menu_metodos = function()
    print("===== Menu Métodos =====")
    io.write("1. Inserir\n2. Remover\n3. Pesquisar\n4. Imprimir\n0. Sair\nEscolha: ")
    return tonumber(io.read())
end

menu_lineares = function()
    print("===== Estruturas Lineares =====")
    io.write("1. Pilha Linear\n2. INOP\nEscolha: ")
    local op = tonumber(io.read())
    print()
    if op > 0 then
        io.write("Capacidade da Estrutra: ")
        local cap = tonumber(io.read())
        if op == 1 then
            pilha_linear(cap)
        end
    end
end

menu_arvores = function()
    print("===== Árvores =====")
    io.write("1. ABP\n2. AVL\n3. Bicolor\n4. TRIE\n0. Retornar\nEscolha: ")
    local op = tonumber(io.read())
    print()
    if op > 0 then
        if op == 1 then
            arvore_abp()
        else
            print("Opção inválida\n")
        end
    end
end

-- Pilha Linear
pilha_linear = function(cap)
    -- Seletor de método ou saída
    local op

    -- Objeto Pilha Linear
    local PilhaLinear = require("modules.PilhaLinear")
    local pilha = PilhaLinear.new(cap)

    while true do
        op = menu_metodos()
        print()
        if op == 0 then
            break

        elseif op == 1 then
            local x = ler_string("Elemento para inserir: ")
            local sucesso,resultado = pcall(pilha.inserir,pilha,x)
            if not sucesso then
                print(resultado)
            end

        elseif op == 2 then
            local sucesso,resultado = pcall(pilha.remover,pilha)

            if sucesso then
                print("REMOVIDO: " .. resultado)
            else
                print(resultado)
            end

        elseif op == 3 then
            local x = ler_string("Elemento para pesquisar: ")
            if pilha:buscar(x) then
                print("Elemento encontrado na estrutura")
            else
                print("Elemento não encontrado na estrutura")
            end

        elseif op == 4 then
            print("===== Pilha Linear =====")
            pilha:imprimir()

        else 
            print("Opção inválida\n")
        end
        print()
    end
end

-- Árvore: ABP
arvore_abp = function()
    -- Seletor de método ou saída
    local op

    -- Objeto Árvore ABP
    local Abp = require("modules.Abp")
    local arvore = Abp.new()

    while true do
        op = menu_metodos()
        print()
        if op == 0 then
            break

        elseif op == 1 then
            local x = ler_int("Elemento para inserir: ")
            local sucesso,resultado = pcall(arvore.inserir,arvore,x)
            if not sucesso then
                print(resultado)
            end

        elseif op == 2 then
            local x = ler_int("Elemento para remover: ")
            local sucesso,resultado = pcall(arvore.remover,arvore,x)

            if sucesso then
                print("REMOVIDO: " .. x)
            else
                print(resultado)
            end

        elseif op == 3 then
            local x = ler_string("Elemento para pesquisar: ")
            if arvore:buscar(x) then
                print("Elemento encontrado na estrutura")
            else
                print("Elemento não encontrado na estrutura")
            end

        elseif op == 4 then
            arvore:imprimir()

        else 
            print("Opção inválida\n")
        end
        print()
    end
end

main()
