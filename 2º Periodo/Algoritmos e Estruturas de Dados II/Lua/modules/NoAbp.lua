local NoAbp = {}
NoAbp.__index = NoAbp

-- Construtor
function NoAbp.new(elemento)
    local self = setmetatable({}, NoAbp)

    self.elemento = elemento
    self.esq = nil
    self.dir = nil

    return self
end

return NoAbp
