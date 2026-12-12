-- TUI: Menu
local menu_listas
local menu_metodos
local menu_arvores
local menu_tabelas
local menu_lineares
local menu_flexiveis
local menu_principal

-- Estruturas
local fila_linear
local pilha_linear
local lista_linear
local fila_flexivel
local pilha_flexivel
--local lista_flexivel
local arvore_abp
local hash_reserva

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
            menu_flexiveis()
        elseif op == 3 then
            menu_arvores()
        elseif op == 4 then
            menu_tabelas()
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

menu_listas = function()
    print("===== Menu Métodos Lista =====")
    print("1. Inserir Inicio\n2. Inserir Fim\n3. Inserir em posicao")
    print("4. Remover Inicio\n5. Remover Fim\n6. Remover em posicao")
    io.write("7. Pesquisar\n8. Imprimir\n0. Sair\nEscolha: ")
    return tonumber(io.read())
end

menu_lineares = function()
    print("===== Estruturas Lineares =====")
    io.write("1. Pilha Linear\n2. Fila Linear\n3. Lista Linear\nEscolha: ")
    local op = tonumber(io.read())
    print()
    if op > 0 then

        local cap
        repeat
            cap = ler_int("Capacidade da estrutura [min:3 - max:50 | sair: -1]: ")
            if cap == -1 then
                print("Retornando...\n")
                return
            elseif cap <= 2 or cap > 50 then
                print("Capacidade inválida - Digite um valor contido no intervalo 2 < CAPACIDADE <= 50\n")
            end
        until cap > 2 and cap <= 50
        print()

        if op == 1 then
            pilha_linear(cap)
        elseif op == 2 then
            fila_linear(cap)
        elseif op == 3 then
            lista_linear(cap)
        end
    end
end

menu_flexiveis = function()
    print("===== Estruturas Flexíveis =====")
    io.write("1. Pilha Flexível\n2. Fila Flexível\n3. Lista Flexível\nEscolha: ")
    local op = tonumber(io.read())
    print()
    if op > 0 then
        if op == 1 then
            pilha_flexivel()
        elseif op == 2 then
            fila_flexivel(cap)
        elseif op == 3 then
            print("[INOP]")
            --lista_flexivel(cap)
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

menu_tabelas = function()
    print("===== Tabelas Hash =====")
    io.write("1. Hash com reserva\n2. Hash com rehash\n3. Hash indireta com Lista simples\n0. Retornar\nEscolha: ")
    local op = tonumber(io.read())
    print()
    if op < 0 then
        error("Opção inválida")
    elseif op > 0 then
        if op == 1 then
            hash_reserva()
        else
            print("Opção inválida\n")
        end
    end
end

--[[ ========== Estruturas Lineares ========== ]]--
-- Pilha Linear
pilha_linear = function(cap)
    -- Seletor de método ou saída
    local op

    -- Objeto Pilha Linear
    local PilhaLinear = require("modules.lineares.PilhaLinear")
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
    print("FIM: Pilha Linear\n")
end

-- Fila Linear
fila_linear = function(cap)
    -- Seletor de método ou saída
    local op

    -- Objeto Fila Linear
    local FilaLinear = require("modules.lineares.FilaLinear")
    local fila = FilaLinear.new(cap)

    while true do
        op = menu_metodos()
        print()
        if op == 0 then
            break

        elseif op == 1 then
            local x = ler_string("Elemento para inserir: ")
            local sucesso,resultado = pcall(fila.inserir,fila,x)
            if not sucesso then
                print(resultado)
            end

        elseif op == 2 then
            local sucesso,resultado = pcall(fila.remover,fila)

            if sucesso then
                print("REMOVIDO: " .. resultado)
            else
                print(resultado)
            end

        elseif op == 3 then
            local x = ler_string("Elemento para pesquisar: ")
            if fila:buscar(x) then
                print("Elemento encontrado na estrutura")
            else
                print("Elemento não encontrado na estrutura")
            end

        elseif op == 4 then
            print("===== Fila Linear =====")
            fila:imprimir()

        else 
            print("Opção inválida\n")
        end
        print()
    end
    print("FIM: Fila Linear\n")
end

-- Lista Linear
lista_linear = function(cap)
    local op,x

    local ListaLinear = require("modules.lineares.ListaLinear")
    local lista = ListaLinear.new(cap)

    while true do
        op = menu_listas()
        print()

        if op >= 1 and op <= 3 then
            x = ler_int("Elemento para inserir: ")
        end

        if op == 0 then
            break

        elseif op == 1 then
            --local x = ler_string("Elemento para inserir: ")
            local sucesso,resultado = pcall(lista.inserirInicio,lista,x)
            if not sucesso then
                print(resultado)
            end

        elseif op == 2 then
            --local x = ler_string("Elemento para inserir: ")
            local sucesso,resultado = pcall(lista.inserirFim,lista,x)
            if not sucesso then
                print(resultado)
            end

        elseif op == 3 then
            --local x = ler_string("Elemento para inserir: ")
            local pos = ler_int("Posicao para inserir: ")
            local sucesso,resultado = pcall(lista.inserirPos,lista,x,pos)
            if not sucesso then
                print(resultado)
            end

        elseif op == 4 then
            local sucesso,resultado = pcall(lista.removerInicio,lista)

            if sucesso then
                print("REMOVIDO: " .. resultado)
            else
                print(resultado)
            end

        elseif op == 5 then
            local sucesso,resultado = pcall(lista.removerFim,lista)

            if sucesso then
                print("REMOVIDO: " .. resultado)
            else
                print(resultado)
            end

        elseif op == 6 then
            local pos = ler_int("Posicao para remover: ")
            local sucesso,resultado = pcall(lista.removerPos,lista,pos)

            if sucesso then
                print("REMOVIDO: " .. resultado)
            else
                print(resultado)
            end

        elseif op == 7 then
            local x = ler_string("Elemento para pesquisar: ")
            if lista:buscar(x) then
                print("Elemento encontrado na estrutura")
            else
                print("Elemento não encontrado na estrutura")
            end

        elseif op == 8 then
            print("===== Lista Linear =====")
            lista:imprimir()

        else 
            print("Opção inválida\n")
        end
        print()
    end
    print("FIM: Lista Linear\n")
end

--[[ ========== Estruturas Flexíveis ========== ]]--
-- Pilha Flexível
pilha_flexivel = function()
    -- Seletor de método ou saída
    local op

    -- Objeto
    local PilhaFlexivel = require("modules.flexiveis.PilhaFlexivel")
    local pilha = PilhaFlexivel.new(cap)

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
            print("===== Pilha Flexivel =====")
            pilha:imprimir()

        else 
            print("Opção inválida\n")
        end
        print()
    end
    print("FIM: Pilha Flexível\n")
end

-- Fila Flexível
fila_flexivel = function()
    -- Seletor de método ou saída
    local op

    -- Objeto
    local FilaFlexivel = require("modules.flexiveis.FilaFlexivel")
    local fila = FilaFlexivel.new(cap)

    while true do
        op = menu_metodos()
        print()
        if op == 0 then
            break

        elseif op == 1 then
            local x = ler_string("Elemento para inserir: ")
            local sucesso,resultado = pcall(fila.inserir,fila,x)
            if not sucesso then
                print(resultado)
            end

        elseif op == 2 then
            local sucesso,resultado = pcall(fila.remover,fila)

            if sucesso then
                print("REMOVIDO: " .. resultado)
            else
                print(resultado)
            end

        elseif op == 3 then
            local x = ler_string("Elemento para pesquisar: ")
            if fila:buscar(x) then
                print("Elemento encontrado na estrutura")
            else
                print("Elemento não encontrado na estrutura")
            end

        elseif op == 4 then
            print("===== Fila Flexivel =====")
            fila:imprimir()

        else 
            print("Opção inválida\n")
        end
        print()
    end
    print("FIM: Fila Flexível\n")
end

--[[ ========== Árvores ========== ]]--
-- Árvore: ABP
arvore_abp = function()
    -- Seletor de método ou saída
    local op

    -- Objeto Árvore ABP
    local Abp = require("modules.arvores.Abp")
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
    print("FIM: Árvore ABP\n")
end

--[[ ========== Tabelas Hash ========== ]]--
-- Hash com reserva
hash_reserva = function()
    -- Seletor de método ou saída
    local op

    -- Capacidade: m = Principal && r = Reserva
    local m = ler_int("Capacidade da área PRINCIPAL da tabela: ")
    local r = ler_int("Capacidade da área RESERVA da tabela: ")

    -- Objeto: Tabela Hash com Reserva
    local Reserva = require("modules.tabelas.Reserva")
    local tabela = Reserva.new(m,r)

    while true do
        op = menu_metodos()
        print()
        if op == 0 then
            break

        elseif op == 1 then
            local x = ler_string("Elemento para inserir: ")
            local sucesso,resultado = pcall(tabela.inserir,tabela,x)
            if not sucesso then
                print(resultado)
            end

        elseif op == 2 then
            local x = ler_string("Elemento para remover: ")
            local sucesso,resultado = pcall(tabela.remover,tabela,x)

            if sucesso then
                print("REMOVIDO: " .. x)
            else
                print(resultado)
            end

        elseif op == 3 then
            local x = ler_string("Elemento para pesquisar: ")
            if tabela:buscar(x) then
                print("Elemento encontrado na estrutura")
            else
                print("Elemento não encontrado na estrutura")
            end

        elseif op == 4 then
            tabela:imprimir()

        else 
            print("Opção inválida\n")
        end
        print()
    end
    print("FIM: Tabela Hash c/ Reserva\n")
end

main()
