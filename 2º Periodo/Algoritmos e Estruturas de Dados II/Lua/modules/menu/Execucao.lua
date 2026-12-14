local Entrada = require("modules.menu.Entrada")
local Seletores = require("modules.menu.Seletores")

local Execucao = {}

-- Métodos Auxiliares
local function ler_elemento(str)
    local x = Entrada.ler_string(str)

    if x == nil or x == "" then
        error("Elemento inválido",0)
    end

    return x
end

local function ler_posicao(str)
    local pos = Entrada.ler_int(str)

    if pos == nil then
        error("Posição inválida",0)
    end

    return pos
end

local function resultado_busca(resp)
    if resp then
        print("Elemento encontrado na estrutura")
    else
        print("Elemento não encontrado na estrutura")
    end
end

local function resultado_remocao(resp)
    if resp == nil then
        error("Elemento não removido",0)
    end

    print("REMOVIDO: " .. tostring(resp))
end

-- Métodos Privados
local function executar_lista(lista,op,nome)
    if op == 1 then
        local x = ler_elemento("Elemento para inserir: ")
        lista:inserirInicio(x)

    elseif op == 2 then
        local x = ler_elemento("Elemento para inserir: ")
        lista:inserirFim(x)

    elseif op == 3 then
        local x = ler_elemento("Elemento para inserir: ")
        local pos = ler_posicao("Posicao para inserir: ")

        lista:inserirPos(x,pos)

    elseif op == 4 then
        resultado_remocao(lista:removerInicio())

    elseif op == 5 then
        resultado_remocao(lista:removerFim())

    elseif op == 6 then
        local pos = ler_posicao("Posicao para remover: ")
        resultado_remocao(lista:removerPos(pos))

    elseif op == 7 then
        local x = ler_elemento("Elemento para pesquisar: ")
        resultado_busca(lista:buscar(x))

    elseif op == 8 then
        print("===== " .. nome .. " =====")
        lista:imprimir()

    else
        print("Opção inválida")
    end
end

local function executar_geral(estrutura,op,nome,tipo)
    if op == 1 then
        local x = ler_elemento("Elemento para inserir: ")
        estrutura:inserir(x)

    elseif op == 2 then

        if tipo == "sequencial" then
            resultado_remocao(estrutura:remover())

        else
            local x = ler_elemento("Elemento para remover: ")
            local resp = estrutura:remover(x)

            if resp == false then
                print("Elemento não encontrado na estrutura")
            else
                resultado_remocao(x)
            end
        end

    elseif op == 3 then
        local x = ler_elemento("Elemento para pesquisar: ")
        local resp = estrutura:buscar(x)

        if tipo == "hash" then
            resp = resp ~= nil and resp > 0
        end

        resultado_busca(resp)

    elseif op == 4 then
        if tipo == "sequencial" then
            print("===== " .. nome .. " =====")
        end

        estrutura:imprimir()

    else
        print("Opção inválida")
    end
end

-- Método Público
function Execucao.executar(estrutura,nome,tipo)
    local op
    local sucesso,resultado

    while true do

        if tipo == "lista" then
            op = Seletores.menu_listas()
        else
            op = Seletores.menu_metodos()
        end

        print()

        if op == 0 then
            break
        end

        if tipo == "lista" then
            sucesso,resultado = pcall(
                executar_lista,estrutura,op,nome
            )
        else
            sucesso,resultado = pcall(
                executar_geral,estrutura,op,nome,tipo
            )
        end

        if not sucesso then
            print(resultado)
        end

        print()
    end

    print("FIM: " .. nome .. "\n")
end

return Execucao
