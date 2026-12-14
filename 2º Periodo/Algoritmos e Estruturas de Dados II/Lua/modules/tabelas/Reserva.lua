local Reserva = {}
Reserva.__index = Reserva

-- Construtor
function Reserva.new(m,r)
    local self = setmetatable({},Reserva)

    self.m = m
    self.r = r
    self.n = 0
    self.tabela = {}

    return self
end

-- Métodos Privados
function Reserva:isFree(pos)
    local resp = false

    if pos < 1 or pos > self.m + self.r then
        error("Posição inválida")
    end
    
    if self.tabela[pos] == nil then
        resp = true
    end
    return resp
end

function Reserva:hash(elemento)
    local soma = 0
    for i=1, #elemento do
        soma = soma + elemento:byte(i)
    end
    return (soma % self.m) + 1
end

-- Validação de parâmetros
function Reserva:validar(elemento)
    local resp
    if elemento == nil or #elemento == 0 then
        resp = false
    else
        resp = true
    end
    return resp
end

-- Métodos Públicos
function Reserva:inserir(elemento)
    if not self:validar(elemento) then
        error("Argumento inválido")
    end

    local pos = self:hash(elemento)

    if self.n == self.m + self.r then
        error("Overflow")
    end

    if self:isFree(pos) then
        self.tabela[pos] = elemento
        self.n = self.n + 1
    else
        for i = 1,self.r do
            pos = self.m + i
            if self:isFree(pos) then
                self.tabela[pos] = elemento
                self.n = self.n + 1
                break
            end
        end
    end
end

function Reserva:buscar(elemento)
    local pos
    local out
    if not self:validar(elemento) then
        error("Argumento inválido")
    else
        pos = self:hash(elemento)
        if self:isFree(pos) then
            out = 0
        elseif self.tabela[pos] == elemento then
            out = pos
        else
            for i=1,self.r do
                pos = self.m + i
                if self.tabela[pos] == elemento then
                    out = pos
                    break
                end
            end
        end
    end
    return out
end

function Reserva:remover(elemento)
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

function Reserva:imprimir()
    if self.n == 0 then
        print("Tabela Hash vazia")
    else
        print("===== Tabela Hash: Reserva =====")
        for i=1,self.m + self.r do
            print(string.format("| %02dº\t %-11s %9s |",
                i,
                self.tabela[i] or "-----",
                i <= self.m and "PRINCIPAL" or "RESERVA"
            ))
            print("--------------------------------")
        end
    end
end

return Reserva
