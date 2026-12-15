local CelulaDupla = require("modules.flexiveis.CelulaDupla")

local ListaDupla = {}
ListaDupla.__index = ListaDupla

-- Construtor
function ListaDupla.new()
    local self = setmetatable({},ListaDupla)

    self.primeiro = CelulaDupla.new("")
    self.ultimo = self.primeiro
    self.n = 0

    return self
end

-- Métodos Privados
local function validar(elemento)
    return elemento ~= nil and elemento ~= ""
end

local function isEmpty(self)
    return self.ultimo == self.primeiro and self.n == 0
end

local function imprimir(celula)
    if celula ~= nil then
        io.write(string.format("%s%s",celula.elemento,(celula.prox == nil) and "]\n" or ", "))
        imprimir(celula.prox)
    end
end

-- Métodos Públicos
function ListaDupla:inserirFim(elemento)
    if not validar(elemento) then
        error("Parâmetro inválido",0)
    end

    local tmp = CelulaDupla.new(elemento)
    tmp.ant = self.ultimo
    self.ultimo = tmp
    self.ultimo.ant.prox = self.ultimo

    if isEmpty(self) then
        self.ultimo.ant = self.primeiro
        self.primeiro.prox = self.ultimo
    end
    
    self.n = self.n+1
end

function ListaDupla:inserirInicio(elemento)
    if not validar(elemento) then
        error("Parâmetro inválido",0)
    end

    local tmp = CelulaDupla.new(elemento)
    tmp.prox = self.primeiro.prox
    tmp.ant = self.primeiro
    self.primeiro.prox = tmp

    if isEmpty(self) then
        self.ultimo = tmp
    end

    self.n = self.n+1
end

function ListaDupla:inserirPos(elemento,pos)
    if not validar(elemento) then
        error("Parâmetro inválido",0)
    end

    if pos > self.n+1 then
        error("Posição fora dos limites da estrutura",0)
    end

    if pos == 1 then self:inserirInicio(elemento)
    elseif pos == pos + 1 then self:inserirFim(elemento)
    else
        local ptr = self.primeiro
        for i = 1,pos do
            ptr = ptr.prox
        end

        local novo = CelulaDupla.new(elemento)
        novo.prox = ptr
        novo.ant = ptr.ant
        novo.ant.prox = novo
        novo.prox.ant = novo
        self.n = self.n+1
    end
end

function ListaDupla:removerInicio()
    if isEmpty(self) then
        error("List Underflow",0)
    end

    local tmp = self.primeiro.prox
    local out = tmp.elemento

    self.primeiro.prox = tmp.prox
    self.primeiro.prox.ant = self.primeiro.prox
    tmp.prox = nil
    tmp.ant = nil
    tmp = nil

    self.n = self.n-1

    if self.n == 0 then self.ultimo = self.primeiro end

    return out
end

function ListaDupla:removerFim()
    if isEmpty(self) then
        error("List Underflow", 0)
    end

    local out = self.ultimo.elemento
    local tmp = self.primeiro

    while tmp.prox ~= self.ultimo do
        tmp = tmp.prox
    end

    self.ultimo = tmp
    self.ultimo.ant = tmp.ant
    self.ultimo.prox = nil
    self.n = self.n - 1

    return out
end

function ListaDupla:removerPos(pos)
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
        for i=1,pos-1 do tmp = tmp.prox end
        local remover = tmp.prox
        out = remover.elemento
        tmp.prox = remover.prox
        remover.prox.ant = tmp
        remover.prox = nil
        remover.ant = nil
        remover = nil
        self.n = self.n-1
    end
    return out
end

function ListaDupla:buscar(elemento)
    if not validar(elemento) then
        error("Parâmetro inválido",0)
    end

    local resp = false

    local ptr = self.primeiro.prox
    while ptr ~= nil and resp == false do
        if ptr.elemento == elemento then
            resp = true
        end
        ptr = ptr.prox
    end
    return resp
end

function ListaDupla:imprimir()
    io.write("Lista: [")
    if not isEmpty(self) then imprimir(self.primeiro.prox)
    else print("]") end
end

return ListaDupla
