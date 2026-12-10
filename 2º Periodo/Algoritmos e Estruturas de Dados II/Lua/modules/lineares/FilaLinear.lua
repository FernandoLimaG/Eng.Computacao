local FilaLinear = {}
FilaLinear.__index = FilaLinear

-- Construtor
function FilaLinear.new(cap)
    local self = setmetatable({}, FilaLinear)

    self.fila = {}
    self.n = 0
    self.cap = cap

    return self
end

function FilaLinear:inserir(elemento)
    if self.n == self.cap then
        error("Qeue Overflow",0)
    else
        self.n = self.n + 1
        self.fila[self.n] = elemento
    end
end

function FilaLinear:remover()
    local out
    if self.n == 0 then
        error("Qeue Underflow",0)
    else
        out = self.fila[1]
        for i=1,self.n - 1 do
            self.fila[i] = self.fila[i+1]
        end
        self.fila[self.n] = nil
        self.n = self.n - 1
    end
    return out
end

function FilaLinear:buscar(x)
    local out = false
    if self.n ~= 0 then
        local i = 1
        while i <= self.n and not out do
            if self.fila[i] == x then
                out = true
            end
            i = i + 1
        end
    end
    return out
end

function FilaLinear:imprimir()
    print("[ " .. table.concat(self.fila, ", ", 1, self.tamanho) .. " ]")
end

return FilaLinear
