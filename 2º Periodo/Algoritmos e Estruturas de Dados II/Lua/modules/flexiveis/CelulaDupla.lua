local CelulaDupla = {}
CelulaDupla.__index = CelulaDupla

function CelulaDupla.new(elemento)
    local self = setmetatable({},CelulaDupla)

    self.ant = nil
    self.prox = nil
    self.elemento = elemento

    return self
end

return CelulaDupla
