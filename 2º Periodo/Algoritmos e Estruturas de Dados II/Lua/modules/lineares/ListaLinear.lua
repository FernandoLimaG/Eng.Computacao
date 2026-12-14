local ListaLinear = {}
ListaLinear.__index = ListaLinear

-- Construtor
function ListaLinear.new(cap)
    local self = setmetatable({}, ListaLinear)

    self.lista = {}
    self.n = 0
    self.cap = cap

    return self
end

function ListaLinear:inserirInicio(elemento)
    if self.n == self.cap then
        error("List Overflow",0)
    end

    for i=self.n,1,-1 do
        self.lista[i+1] = self.lista[i]
    end
    self.lista[1] = elemento
    self.n = self.n+1
end

function ListaLinear:inserirFim(elemento)
    if self.n == self.cap then
        error("List Overflow",0)
    else
        self.n = self.n + 1
        self.lista[self.n] = elemento
    end
end

function ListaLinear:inserirPos(elemento,pos)
    if self.n == self.cap then
        error("List Overflow")
    end

    if pos < 1 or pos > self.n+1 then
        error("Posicao invalida")
    end

    if pos == 1 then self:inserirInicio(elemento)
    elseif pos == self.n+1 then self:inserirFim(elemento)
    else
        for i=self.n,pos,-1 do
            self.lista[i+1] = self.lista[i]
        end
        self.lista[pos] = elemento
        self.n = self.n+1
    end
end

function ListaLinear:removerInicio()
    local out
    if self.n == 0 then
        error("List Underflow",0)
    else
        out = self.lista[1]
        for i=1,self.n - 1 do
            self.lista[i] = self.lista[i+1]
        end
        self.lista[self.n] = nil
        self.n = self.n - 1
    end
    return out
end

function ListaLinear:removerFim()
    local out
    if self.n == 0 then
        error("List Underflow",0)
    else
        out = self.lista[self.n]
        self.lista[self.n] = nil
        self.n = self.n - 1
    end
    return out
end

function ListaLinear:removerPos(pos)
    local out
    
    if self.n == 0 then error("List Underflow") end
    if pos < 1 or pos > self.n then error ("Indice invalido") end

    if pos == 1 then out = self:removerInicio()
    elseif pos == self.n then out = self:removerFim()
    else
        out = self.lista[pos]
        for i = pos,self.n-1 do
            self.lista[i] = self.lista[i+1]
        end
        self.lista[self.n] = nil
        self.n = self.n-1
    end
    return out
end

function ListaLinear:buscar(x)
    local out = false
    for i=1,self.n do
        if tostring(self.lista[i]) == x then
            out = true
            break
        end
    end
    return out
end

function ListaLinear:imprimir()
    print("Lista: [ " .. table.concat(self.lista, ", ", 1, self.n) .. " ]")
end

return ListaLinear
