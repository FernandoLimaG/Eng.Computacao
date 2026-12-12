local Celula = {}
Celula.__index = Celula

-- Construtor
function Celula.new(elemento)
    local self = setmetatable({},Celula)

    self.elemento = elemento
    self.prox = nil

    return self
end

return Celula
