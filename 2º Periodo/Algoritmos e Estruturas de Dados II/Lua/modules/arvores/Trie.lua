local NoTrie = require("modules.arvores.NoTrie")

local Trie = {}
Trie.__index = Trie

function Trie.new()
    local self = setmetatable({},Trie)

    self.raiz = NoTrie.new('\0')

    return self
end

-- Métodos Privados
local function inserir(elemento,i,no)
    local len = #elemento
    local letra = elemento:sub(i,i)
    local filho = no:getFilho(letra)

    if filho == nil then
        filho = NoTrie.new(letra)
        no:setFilho(filho)
        no.n = no.n+1
    end

    if i == len then filho.folha = true
    elseif i < len then inserir(elemento,i+1,filho)
    else error("Inserção inválida: Duplicatas não permitidas")
    end
end

local function remover(elemento,i,no)
    local resp = false
    local len = #elemento
    local letra = elemento:sub(i,i)
    local filho = no:getFilho(letra)

    if filho ~= nil then
        if i == len then
            if filho.folha then
                filho.folha = false
                resp = true
            end
        elseif i < len then
            resp = remover(elemento,i+1,filho)
        end

        if resp and not filho.folha and not filho:temFilhos() then
            no:removerFilho(letra)
        end
    end

    return resp
end

local function buscar(elemento,i,no)
    local resp
    local len = #elemento
    local letra = elemento:sub(i,i)
    local filho = no:getFilho(letra)

    if filho == nil then resp = false
    elseif i == len then resp = filho.folha
    elseif i < len then resp = buscar(elemento,i+1,filho)
    else error("Erro de pesquisa")
    end
    
    return resp
end

local function imprimir(nome,no)
    if no.folha then
        print(nome)
    end
    for _,filho in pairs(no.filhos) do
        imprimir(nome .. filho.elemento,filho)
    end
end

local function validar(nome)
    return #nome > 0 and nome ~= nil
end

-- Métodos Públicos
function Trie:inserir(nome)
    if validar(nome) then inserir(nome,1,self.raiz) end
end

function Trie:remover(nome)
    local resp = false

    if validar(nome) then
        resp = remover(nome,1,self.raiz)
    end

    return resp
end

function Trie:buscar(nome)
    local resp = false
    if validar(nome)
        then resp = buscar(nome,1,self.raiz)
    end
    return resp
end

function Trie:imprimir()
    print("===== Árvore Trie =====")
    imprimir("",self.raiz)
end

return Trie
