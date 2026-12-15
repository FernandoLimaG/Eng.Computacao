local NoBicolor = require("modules.arvores.NoBicolor")

local Bicolor = {}
Bicolor.__index = Bicolor

-- Construtor
function Bicolor.new()
    local self = setmetatable({}, Bicolor)
    self.raiz = nil
    return self
end

-- Métodos Auxiliares
local function inverterCores(i)
    i.cor = not i.cor

    if i.esq ~= nil then
        i.esq.cor = not i.esq.cor
    end

    if i.dir ~= nil then
        i.dir.cor = not i.dir.cor
    end
end

local function menor(i)
    while i.esq ~= nil do i = i.esq end
    return i
end

-- Rotações
local function rotacaoEsq(i)
    local noDir = i.dir

    i.dir = noDir.esq
    noDir.esq = i

    noDir.cor = i.cor
    i.cor = true

    return noDir
end

local function rotacaoDir(i)
    local noEsq = i.esq

    i.esq = noEsq.dir
    noEsq.dir = i

    noEsq.cor = i.cor
    i.cor = true

    return noEsq
end

-- Balanceamento
local function balancear(i)
    if NoBicolor.isVermelho(i.dir) then
        i = rotacaoEsq(i)
    end

    if NoBicolor.isVermelho(i.esq) and
       NoBicolor.isVermelho(i.esq.esq) then
        i = rotacaoDir(i)
    end

    if NoBicolor.isVermelho(i.esq) and
       NoBicolor.isVermelho(i.dir) then
        inverterCores(i)
    end

    return i
end

-- Métodos Auxiliares de Remoção
local function moverVermelhoEsq(i)
    inverterCores(i)

    if i.dir ~= nil and
       NoBicolor.isVermelho(i.dir.esq) then
        i.dir = rotacaoDir(i.dir)
        i = rotacaoEsq(i)
        inverterCores(i)
    end

    return i
end

local function moverVermelhoDir(i)
    inverterCores(i)

    if i.esq ~= nil and
       NoBicolor.isVermelho(i.esq.esq) then
        i = rotacaoDir(i)
        inverterCores(i)
    end

    return i
end

local function removerMenor(i)
    if i.esq == nil then i = nil
    else
        if not NoBicolor.isVermelho(i.esq) and
           not NoBicolor.isVermelho(i.esq.esq) then
            i = moverVermelhoEsq(i)
        end

        i.esq = removerMenor(i.esq)
        i = balancear(i)
    end

    return i
end

-- Métodos Privados
local function inserir(elemento, i)
    if i == nil then i = NoBicolor.new(elemento)
    elseif elemento < i.elemento then i.esq = inserir(elemento, i.esq)
    elseif elemento > i.elemento then i.dir = inserir(elemento, i.dir)
    else error("Elemento duplicado", 0) end

    if NoBicolor.isVermelho(i.dir) and
       not NoBicolor.isVermelho(i.esq) then
        i = rotacaoEsq(i)
    end

    if NoBicolor.isVermelho(i.esq) and
       NoBicolor.isVermelho(i.esq.esq) then
        i = rotacaoDir(i)
    end

    if NoBicolor.isVermelho(i.esq) and
       NoBicolor.isVermelho(i.dir) then
        inverterCores(i)
    end

    return i
end

local function remover(x, i)
    if x < i.elemento then
        if not NoBicolor.isVermelho(i.esq) and
           not NoBicolor.isVermelho(i.esq.esq) then
            i = moverVermelhoEsq(i)
        end

        i.esq = remover(x, i.esq)
    else
        if NoBicolor.isVermelho(i.esq) then
            i = rotacaoDir(i)
        end

        if x == i.elemento and i.dir == nil then
            i = nil
        else
            if not NoBicolor.isVermelho(i.dir) and
               not NoBicolor.isVermelho(i.dir.esq) then
                i = moverVermelhoDir(i)
            end

            if x == i.elemento then
                local tmp = menor(i.dir)
                i.elemento = tmp.elemento
                i.dir = removerMenor(i.dir)
            else
                i.dir = remover(x, i.dir)
            end
        end
    end

    if i ~= nil then i = balancear(i) end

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
function Bicolor:inserir(elemento)
    self.raiz = inserir(elemento, self.raiz)
    self.raiz.cor = false
end

function Bicolor:remover(x)
    if not buscar(x, self.raiz) then
        error("Elemento não encontrado", 0)
    end

    if not NoBicolor.isVermelho(self.raiz.esq) and
       not NoBicolor.isVermelho(self.raiz.dir) then
        self.raiz.cor = true
    end

    self.raiz = remover(x, self.raiz)

    if self.raiz ~= nil then
        self.raiz.cor = false
    end
end

function Bicolor:buscar(x)
    return buscar(x, self.raiz)
end

-- Impressão
function Bicolor:imprimir()
    -- Seleção de caminhamento
    local op

    repeat
        print("- Selecione o caminhamento:")
        io.write("1. Em Ordem\n2. Pré Ordem\n3. Pós Ordem\n0. Sair\nEscolha: ")
        op = tonumber(io.read())

        if op == nil or op < 0 or op > 3 or op % 1 ~= 0 then
            print("\nOpção inválida, tente novamente\n")
        end
    until op ~= nil and op >= 0 and op <= 3 and op % 1 == 0

    if op ~= 0 then
        print("\n===== Árvore Bicolor =====")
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

return Bicolor
