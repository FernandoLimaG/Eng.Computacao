local Celula = require("modules.flexiveis.Celula")

local PilhaFlexivel = {}
PilhaFlexivel.__index = PilhaFlexivel

-- Construtor
function PilhaFlexivel.new()
    local self = setmetatable({},PilhaFlexivel)

    self.primeiro = Celula.new(nil)
    self.ultimo = self.primeiro
    self.n = 0

    return self
end

-- Métodos Auxiliares
local function isEmpty(self) return self.ultimo == self.primeiro or self.n == 0 end

-- Métodos Privados
local function buscar(celula,alvo)
    local resp
    if celula == nil then resp = false
    elseif celula.elemento == alvo then resp = true
    else resp = buscar(celula.prox,alvo) end
    return resp
end

local function imprimir(cabeca,celula)
    if celula ~= nil then
        imprimir(cabeca,celula.prox)
        io.write(string.format("%s%s",celula.elemento,(celula == cabeca.prox) and "]\n" or ", "))
    end
end

-- Métodos Públicos
function PilhaFlexivel:inserir(elemento)
    self.ultimo.prox = Celula.new(elemento)
    self.ultimo = self.ultimo.prox
    self.n = self.n+1
end

function PilhaFlexivel:remover()
    if isEmpty(self) then
        error("Stack Underflow",0)
    end

    local out = self.ultimo.elemento
    local Celula tmp = self.primeiro
    
    while tmp ~= nil and tmp.prox ~= self.ultimo do
        tmp = tmp.prox
    end

    self.ultimo = tmp
    self.ultimo.prox = tmp.prox
    tmp.prox = nil
    self.n = self.n-1
    
    if isEmpty(self) then
        self.ultimo = self.primeiro
    end

    return out
end

function PilhaFlexivel:buscar(elemento)
    return buscar(self.primeiro.prox,elemento)
end

function PilhaFlexivel:imprimir()
    io.write("Pilha: [")
    if not isEmpty(self) then imprimir(self.primeiro,self.primeiro.prox)
    else print("]") end
end

return PilhaFlexivel
