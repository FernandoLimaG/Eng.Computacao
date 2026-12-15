local No234 = {}
No234.__index = No234

-- Construtor
function No234.new(elemento)
    local self = setmetatable({}, No234)

    self.elementos = {}
    self.filhos = {}

    if elemento ~= nil then
        self.elementos[1] = elemento
    end

    return self
end

-- Métodos Públicos
function No234:isFolha()
    return #self.filhos == 0
end

function No234:isCheio()
    return #self.elementos == 3
end

function No234:getN()
    return #self.elementos
end

return No234
