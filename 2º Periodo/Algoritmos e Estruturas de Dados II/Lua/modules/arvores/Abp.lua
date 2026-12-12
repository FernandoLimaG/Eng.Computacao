local NoAbp = require("modules.arvores.NoAbp")

local Abp = {}
Abp.__index = Abp

-- Construtor
function Abp.new()
    local self = setmetatable({}, Abp)

    self.raiz = nil

    return self
end

-- Inserção recursiva
local function inserirRec(elemento, i)
    if i == nil then
        i = NoAbp.new(elemento)

    elseif elemento < i.elemento then
        i.esq = inserirRec(elemento, i.esq)

    elseif elemento > i.elemento then
        i.dir = inserirRec(elemento, i.dir)

    else
        error("Elemento duplicado", 0)
    end

    return i
end

-- Inserção
function Abp:inserir(elemento)
    self.raiz = inserirRec(elemento, self.raiz)
end

-- Remoção recursiva
local function removerRec(x, i)
    if i == nil then
        error("Elemento não encontrado", 0)

    elseif x < i.elemento then
        i.esq = removerRec(x, i.esq)

    elseif x > i.elemento then
        i.dir = removerRec(x, i.dir)

    elseif i.dir == nil then
        i = i.esq

    elseif i.esq == nil then
        i = i.dir

    else
        local tmp = i.esq

        while tmp.dir ~= nil do
            tmp = tmp.dir
        end

        i.elemento = tmp.elemento
        i.esq = removerRec(tmp.elemento, i.esq)
    end

    return i
end

-- Remoção
function Abp:remover(x)
    self.raiz = removerRec(x, self.raiz)
end

-- Pesquisa recursiva
local function buscarRec(x, i)
    local out

    if i == nil then
        out = false

    elseif x == i.elemento then
        out = true

    elseif x < i.elemento then
        out = buscarRec(x, i.esq)

    else
        out = buscarRec(x, i.dir)
    end

    return out
end

-- Pesquisa
function Abp:buscar(x)
    return buscarRec(x, self.raiz)
end

-- Caminhamento Central
local function emOrdem(i)
    if i ~= nil then
        emOrdem(i.esq)
        io.write(i.elemento .. " ")
        emOrdem(i.dir)
    end
end

-- Caminhamento Pré-Ordem
local function preOrdem(i)
    if i ~= nil then
        io.write(i.elemento .. " ")
        preOrdem(i.esq)
        preOrdem(i.dir)
    end
end

-- Caminhamento Pós-Ordem
local function posOrdem(i)
    if i ~= nil then
        posOrdem(i.esq)
        posOrdem(i.dir)
        io.write(i.elemento .. " ")
    end
end

-- Impressão
function Abp:imprimir()
    -- Seleção de caminhamento
    local op

    repeat
        print("- Selecione o caminhamento:")
        io.write("1. Em Ordem\n2. Pré Ordem\n3. Pós Ordem\n0. Sair\nEscolha: ")
        op = tonumber(io.read())
        if op < 0 or op > 3 then
            print("\nOpção inválida, tente novamente\n")
        end
    until op >= 0 and op <= 3

    if op ~= 0 then
        print("\n===== Árvore Binária de Pesquisa (ABP) =====")
        if op == 1 then
            io.write("EM ORDEM: [ ")
            emOrdem(self.raiz)
        elseif op == 2 then
            io.write("PRÉ ORDEM: [ ")
            preOrdem(self.raiz)
        else
            io.write("PÓS ORDEM: [ ")
            posOrdem(self.raiz)
        end
        print("]")
    end
end

return Abp
