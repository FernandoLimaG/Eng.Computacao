local NoAbp = require("modules.arvores.NoAbp")

local Abp = {}
Abp.__index = Abp

-- Construtor
function Abp.new()
    local self = setmetatable({}, Abp)
    self.raiz = nil
    return self
end

-- Métodos Privados
local function inserir(elemento, i)
    if i == nil then i = NoAbp.new(elemento)
    elseif elemento < i.elemento then i.esq = inserir(elemento, i.esq)
    elseif elemento > i.elemento then i.dir = inserir(elemento, i.dir)
    else error("Elemento duplicado", 0) end
    return i
end

local function remover(x, i)
    if i == nil then
        error("Elemento não encontrado", 0)

    elseif x < i.elemento then i.esq = remover(x, i.esq)
    elseif x > i.elemento then i.dir = remover(x, i.dir)
    elseif i.dir == nil then i = i.esq
    elseif i.esq == nil then i = i.dir
    else
        local tmp = i.esq
        while tmp.dir ~= nil do tmp = tmp.dir end

        i.elemento = tmp.elemento
        i.esq = remover(tmp.elemento, i.esq)
    end

    return i
end

local function buscar(x, i)
    local out

    if i == nil then out = false
    elseif x == i.elemento then out = true
    elseif x < i.elemento then out = buscar(x, i.esq)
    else out = buscar(x, i.dir) end

    return out
end

-- Caminhamentos
-- 1. Central
local function emOrdem(i)
    if i ~= nil then
        emOrdem(i.esq)
        io.write(i.elemento .. " ")
        emOrdem(i.dir)
    end
end

-- 2. Pré-Ordem
local function preOrdem(i)
    if i ~= nil then
        io.write(i.elemento .. " ")
        preOrdem(i.esq)
        preOrdem(i.dir)
    end
end

-- 3. Pós-Ordem
local function posOrdem(i)
    if i ~= nil then
        posOrdem(i.esq)
        posOrdem(i.dir)
        io.write(i.elemento .. " ")
    end
end

-- Métodos Públicos 
function Abp:inserir(elemento)
    self.raiz = inserir(elemento, self.raiz)
end

function Abp:remover(x)
    self.raiz = remover(x, self.raiz)
end

function Abp:buscar(x)
    return buscar(x, self.raiz)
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
