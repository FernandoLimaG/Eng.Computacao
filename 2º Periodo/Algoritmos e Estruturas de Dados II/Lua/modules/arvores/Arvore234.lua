local No234 = require("modules.arvores.No234")

local Arvore234 = {}
Arvore234.__index = Arvore234

-- Construtor
function Arvore234.new()
    local self = setmetatable({}, Arvore234)
    self.raiz = nil
    return self
end

-- Métodos Auxiliares
local function getPosicao(x, i)
    local pos = 1

    while pos <= i:getN() and x > i.elementos[pos] do
        pos = pos + 1
    end

    return pos
end

local function menor(i)
    while not i:isFolha() do
        i = i.filhos[1]
    end

    return i.elementos[1]
end

local function maior(i)
    while not i:isFolha() do
        i = i.filhos[i:getN()+1]
    end

    return i.elementos[i:getN()]
end

-- Divisão de Nó (Split)
local function dividir(i, pos)
    local filho = i.filhos[pos]
    local novo = No234.new()

    local meio = filho.elementos[2]

    novo.elementos[1] = filho.elementos[3]

    filho.elementos[3] = nil
    filho.elementos[2] = nil

    if not filho:isFolha() then
        novo.filhos[1] = filho.filhos[3]
        novo.filhos[2] = filho.filhos[4]

        filho.filhos[4] = nil
        filho.filhos[3] = nil
    end

    table.insert(i.elementos, pos, meio)
    table.insert(i.filhos, pos+1, novo)
end

-- Métodos Auxiliares de Remoção
-- 1. Empréstimo do irmão esquerdo
local function emprestarEsq(i, pos)
    local filho = i.filhos[pos]
    local irmao = i.filhos[pos-1]

    table.insert(filho.elementos, 1, i.elementos[pos-1])

    i.elementos[pos-1] = table.remove(irmao.elementos)

    if not irmao:isFolha() then
        table.insert(filho.filhos, 1, table.remove(irmao.filhos))
    end
end

-- 2. Empréstimo do irmão direito
local function emprestarDir(i, pos)
    local filho = i.filhos[pos]
    local irmao = i.filhos[pos+1]

    table.insert(filho.elementos, i.elementos[pos])

    i.elementos[pos] = table.remove(irmao.elementos, 1)

    if not irmao:isFolha() then
        table.insert(filho.filhos, table.remove(irmao.filhos, 1))
    end
end

-- 3. Fusão de Nós (Merge)
local function fundir(i, pos)
    local filho = i.filhos[pos]
    local irmao = i.filhos[pos+1]

    table.insert(filho.elementos, i.elementos[pos])

    for j=1,irmao:getN() do
        table.insert(filho.elementos, irmao.elementos[j])
    end

    for j=1,#irmao.filhos do
        table.insert(filho.filhos, irmao.filhos[j])
    end

    table.remove(i.elementos, pos)
    table.remove(i.filhos, pos+1)
end

-- 4. Preparação do Filho
local function prepararFilho(i, pos)
    if pos > 1 and i.filhos[pos-1]:getN() > 1 then
        emprestarEsq(i, pos)

    elseif pos <= i:getN() and
           i.filhos[pos+1]:getN() > 1 then
        emprestarDir(i, pos)

    elseif pos <= i:getN() then
        fundir(i, pos)

    else
        fundir(i, pos-1)
        pos = pos - 1
    end

    return pos
end

-- Métodos Privados
local function inserir(elemento, i)
    local pos = getPosicao(elemento, i)

    if i:isFolha() then
        table.insert(i.elementos, pos, elemento)
    else
        if i.filhos[pos]:isCheio() then
            dividir(i, pos)

            if elemento > i.elementos[pos] then
                pos = pos + 1
            end
        end

        inserir(elemento, i.filhos[pos])
    end
end

local function remover(x, i)
    local pos = getPosicao(x, i)

    if pos <= i:getN() and x == i.elementos[pos] then
        if i:isFolha() then
            table.remove(i.elementos, pos)

        elseif i.filhos[pos]:getN() > 1 then
            local tmp = maior(i.filhos[pos])

            i.elementos[pos] = tmp
            remover(tmp, i.filhos[pos])

        elseif i.filhos[pos+1]:getN() > 1 then
            local tmp = menor(i.filhos[pos+1])

            i.elementos[pos] = tmp
            remover(tmp, i.filhos[pos+1])

        else
            fundir(i, pos)
            remover(x, i.filhos[pos])
        end
    else
        if i.filhos[pos]:getN() == 1 then
            pos = prepararFilho(i, pos)
        end

        remover(x, i.filhos[pos])
    end
end

local function buscar(x, i)
    local out = false

    if i ~= nil then
        local pos = getPosicao(x, i)

        if pos <= i:getN() and x == i.elementos[pos] then
            out = true
        elseif not i:isFolha() then
            out = buscar(x, i.filhos[pos])
        end
    end

    return out
end

-- Caminhamentos
-- 1. Central
local function emOrdem(i)
    if i ~= nil then
        for j=1,i:getN() do
            emOrdem(i.filhos[j])
            io.write(i.elementos[j] .. " ")
        end

        emOrdem(i.filhos[i:getN()+1])
    end
end

-- 2. Pré-Ordem
local function preOrdem(i)
    if i ~= nil then
        for j=1,i:getN() do
            io.write(i.elementos[j] .. " ")
        end

        for j=1,#i.filhos do
            preOrdem(i.filhos[j])
        end
    end
end

-- 3. Pós-Ordem
local function posOrdem(i)
    if i ~= nil then
        for j=1,#i.filhos do
            posOrdem(i.filhos[j])
        end

        for j=1,i:getN() do
            io.write(i.elementos[j] .. " ")
        end
    end
end

-- Métodos Públicos
function Arvore234:inserir(elemento)
    if buscar(elemento, self.raiz) then
        error("Elemento duplicado", 0)
    end

    if self.raiz == nil then
        self.raiz = No234.new(elemento)
    else
        if self.raiz:isCheio() then
            local novaRaiz = No234.new()

            novaRaiz.filhos[1] = self.raiz
            dividir(novaRaiz, 1)

            self.raiz = novaRaiz
        end

        inserir(elemento, self.raiz)
    end
end

function Arvore234:remover(x)
    if not buscar(x, self.raiz) then
        error("Elemento não encontrado", 0)
    end

    remover(x, self.raiz)

    if self.raiz:getN() == 0 then
        self.raiz = self.raiz.filhos[1]
    end
end

function Arvore234:buscar(x)
    return buscar(x, self.raiz)
end

-- Impressão
function Arvore234:imprimir()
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
        print("\n===== Árvore 2-3-4 =====")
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

return Arvore234
