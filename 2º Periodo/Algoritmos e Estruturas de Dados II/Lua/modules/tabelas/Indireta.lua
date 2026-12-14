local ListaFlexivel = require("modules.flexiveis.ListaFlexivel")

local Indireta = {}
Indireta.__index = Indireta

function Indireta.new(tam)
    local self = setmetatable({},Indireta)

    self.tam = tam
    self.tabela = {}

    for i=1,tam do self.tabela[i] = ListaFlexivel.new() end

    return self
end

-- Métodos Privados
local function isEmpty(lista) return lista.ultimo == lista.primeiro or lista.n == 0 end

local function validar(elemento)
    return elemento ~= nil and elemento ~= ""
end

local function hash(elemento,tam)
    local soma = 0
    for i=1,#elemento do soma = soma + elemento:byte(i) end
    return soma % tam
end

local function listaRemover(elemento,i)
    local resp
    if i == nil then
        resp = nil
    elseif i.prox.elemento == elemento then
        local tmp = i.prox
        resp = tmp.elemento

        i.prox = tmp.prox
        tmp.prox = nil
        tmp = nil
    else
        resp = listaRemover(elemento,i.prox)
    end
    return resp
end

-- Métodos Públicos
function Indireta:inserir(elemento)
    if not validar(elemento) then
        error("Parâmetro inválido")
    end

    local pos = hash(elemento,self.tam)
    self.tabela[pos]:inserirFim(elemento)
end

function Indireta:remover(elemento)
    local resp = nil

    if not validar(elemento) then
        error("Parâmetro inválido")
    end

    local pos = hash(elemento,self.tam)

    if not isEmpty(self.tabela[pos]) then
        resp = listaRemover(elemento,self.tabela[pos].primeiro)
    end

    return resp
end

function Indireta:buscar(elemento)
    if not validar(elemento) then error("Parâmetro inválido") end

    local pos = hash(elemento,self.tam)

    return self.tabela[pos]:buscar(elemento) and pos or 0
end

function Indireta:imprimir()
    print("===== Tabela Hash Indireta c/ Lista Simples =====")
    
    for i=1,self.tam do
        if self.tabela[i] ~= nil then
            io.write(i.."ª ")
            self.tabela[i]:imprimir()
        else
            print("-----")
        end
    end
end

return Indireta
