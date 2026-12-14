local Celula = require("modules.flexiveis.Celula")

local ListaFlexivel = {}
ListaFlexivel.__index = ListaFlexivel

-- Construtor
function ListaFlexivel.new()
    local self = setmetatable({},ListaFlexivel)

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
function ListaFlexivel:inserirInicio(elemento)
    local tmp = Celula.new(elemento)
    tmp.prox = self.primeiro.prox
    self.primeiro.prox = tmp

    if isEmpty(self) then
        self.ultimo = tmp
    end

    self.n = self.n+1
end

function ListaFlexivel:inserirFim(elemento)
    self.ultimo.prox = Celula.new(elemento)
    self.ultimo = self.ultimo.prox
    self.n = self.n+1
end

function ListaFlexivel:inserirPos(elemento,pos)
    if pos < 1 or pos > self.n+1 then
        error("Posição fora dos limites da estrutura")
    end

    if pos == 1 then self:inserirInicio(elemento)
    elseif pos == self.n+1 then self:inserirFim(elemento)
    else
        local tmp = self.primeiro
        local i = 1
        while tmp ~= nil and i < pos do
            i = i+1
            tmp = tmp.prox
        end

        local novo = Celula.new(elemento)
        novo.prox = tmp.prox
        tmp.prox = novo
        self.n = self.n+1
    end
end

function ListaFlexivel:removerInicio()
    if isEmpty(self) then
        error("List Underflow",0)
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

function ListaFlexivel:removerFim()
    if isEmpty(self) then
        error("List Underflow",0)
    end

    local out = self.ultimo.elemento
    local tmp = self.primeiro
    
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

function ListaFlexivel:removerPos(pos)
    local out = nil

    if isEmpty(self) then
        error("List Underflow",0)
    end

    if pos < 1 or pos > self.n then
        error("Posição fora dos limites da estrutura")
    end

    if pos == 1 then out = self:removerInicio()
    elseif pos == self.n then out = self:removerFim()
    else
        local tmp = self.primeiro
        local i = 1
        while tmp ~= nil and i < pos do
            i = i+1
            tmp = tmp.prox
        end

        local remover = tmp.prox
        out = remover.elemento
        tmp.prox = remover.prox
        remover.prox = nil
        remover = nil
        self.n = self.n-1
    end
    return out
end

function ListaFlexivel:buscar(elemento)
    return buscar(self.primeiro.prox,elemento)
end

function ListaFlexivel:imprimir()
    io.write("Lista: [")
    if not isEmpty(self) then imprimir(self.primeiro.prox)
    else print("]") end
end

return ListaFlexivel
