local NoAvl = {}
NoAvl.__index = NoAvl

-- Construtor
function NoAvl.new(elemento)
    local self = setmetatable({}, NoAvl)

    self.elemento = elemento
    self.esq = nil
    self.dir = nil
    self.nivel = 1

    return self
end

-- Métodos Públicos
function NoAvl.getNivel(i)
    local out = 0

    if i ~= nil then out = i.nivel end

    return out
end

function NoAvl:setNivel()
    self.nivel = 1 + math.max(
        NoAvl.getNivel(self.esq),
        NoAvl.getNivel(self.dir)
    )
end

return NoAvl
