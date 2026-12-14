local PilhaLinear = {}
PilhaLinear.__index = PilhaLinear

-- Construtor
function PilhaLinear.new(cap)
    local self = setmetatable({}, PilhaLinear)

    self.pilha = {}
    self.n = 0
    self.cap = cap

    return self
end

function PilhaLinear:inserir(elemento)
    if self.n == self.cap then
        error("Stack Overflow",0)
    else
        self.n = self.n + 1
        self.pilha[self.n] = elemento
    end
end

function PilhaLinear:remover()
    local out
    if self.n == 0 then
        error("Stack Underflow",0)
    else
        out = self.pilha[self.n]
        self.pilha[self.n] = nil
        self.n = self.n - 1
    end
    return out
end

function PilhaLinear:buscar(x)
    local out = false
    if self.n ~= 0 then
        local i = 1
        while i <= self.n and not out do
            if self.pilha[i] == x then
                out = true
            end
            i = i + 1
        end
    end
    return out
end

function PilhaLinear:imprimir()
    print("Pilha: [ " .. table.concat(self.pilha, ", ", 1, self.n) .. " ]")
end

return PilhaLinear
