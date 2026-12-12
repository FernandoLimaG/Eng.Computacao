local Celula = require("modules.flexiveis.Celula")

local FilaFlexivel = {}
FilaFlexivel.__index = FilaFlexivel

-- Construtor
function FilaFlexivel.new()
    local self = setmetatable({},FilaFlexivel)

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

local function imprimir(celula)
    if celula ~= nil then
        io.write(string.format("%s%s",celula.elemento,(celula.prox == nil) and "]\n" or ", "))
        imprimir(celula.prox)
    end
end

-- Métodos Públicos
function FilaFlexivel:inserir(elemento)
    self.ultimo.prox = Celula.new(elemento)
    self.ultimo = self.ultimo.prox
    self.n = self.n+1
end

function FilaFlexivel:remover()
    if isEmpty(self) then
        error("Stack Underflow",0)
    end

    local Celula tmp = self.primeiro.prox
    local out = tmp.elemento

    self.primeiro.prox = tmp.prox
    tmp.prox = nil
    tmp = nil

    self.n = self.n-1
    if self.n == 0 then self.ultimo = self.primeiro end

    return out
end

function FilaFlexivel:buscar(elemento)
    return buscar(self.primeiro.prox,elemento)
end

function FilaFlexivel:imprimir()
    io.write("Fila: [")
    if not isEmpty(self) then imprimir(self.primeiro.prox)
    else print("]") end
end

return FilaFlexivel
