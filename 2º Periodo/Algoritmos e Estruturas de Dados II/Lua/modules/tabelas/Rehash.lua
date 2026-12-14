local Rehash = {}
Rehash.__index = Rehash

-- Construtor
function Rehash.new(tam)
    local self = setmetatable({},Rehash)

    self.n = 0
    self.tam = tam
    self.tabela = {}

    return self
end

-- Métodos Privados
local function isFree(pos,self)
    local resp = false

    if pos < 1 or pos > self.tam then
        error("Posição inválida")
    end
    
    if self.tabela[pos] == nil then
        resp = true
    end
    return resp
end

local function soma(elemento)
    local soma = 0
    for i=1,#elemento do
        soma = soma + elemento:byte(i)
    end
    return soma
end

local function hash(elemento,tam)
    return (soma(elemento) % tam) + 1
end

local function rehash(elemento,tam)
    return ((soma(elemento) + 1) % tam) + 1
end

-- Validação de parâmetros
local function validar(elemento)
    local resp
    if elemento == nil or #elemento == 0 then
        resp = false
    else
        resp = true
    end
    return resp
end

-- Métodos Públicos
function Rehash:inserir(elemento)
    if not validar(elemento) then
        error("Argumento inválido")
    end

    local pos = hash(elemento,self.tam)

    if self.n == self.tam then
        error("Overflow")
    end

    if isFree(pos,self) then
        self.tabela[pos] = elemento
        self.n = self.n + 1
    else
        pos = rehash(elemento,self.tam)
        if isFree(pos,self) then
            self.tabela[pos] = elemento
            self.n = self.n+1
        end
    end
end

function Rehash:buscar(elemento)
    local pos
    if not validar(elemento) then
        error("Argumento inválido")
    end

    pos = hash(elemento,self.tam)
    if isFree(pos,self) then
        pos = 0
    elseif self.tabela[pos] ~= elemento then
        pos = rehash(elemento,self.tam)
        if self.tabela[pos] ~= elemento then
            pos = 0
        end
    end
    return pos 
end

function Rehash:remover(elemento)
    local resp = false
    local pos = self:buscar(elemento)
    
    -- Remover utiliza índica retornado do método de pesquisa
    -- Como em LUA, arranjos são indexados em 1:
    --  1. buscar(elemento) == 0: Não encontrado o elemento
    --  2. buscar(elemento) > 0: Remover elemento no índice retornado
    if pos ~= 0 then
        resp = true
        self.tabela[pos] = nil
        self.n = self.n - 1
    end
    return resp
end

function Rehash:imprimir()
    if self.n == 0 then
        print("Tabela Hash vazia")
    else
        print("===== Tabela Hash: Rehash =====")
        for i=1,self.tam do
            print(string.format("| %02dº\t %-11s %9s |",
                i,
                self.tabela[i] or "-----",
                self.tabela[i] and
                    ((hash(self.tabela[i],self.tam) == i) and "HASH" or "REHASH") or "-----"
            ))
            print("--------------------------------")
        end
    end
end

return Rehash
