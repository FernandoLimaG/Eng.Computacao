local NoBicolor = {}
NoBicolor.__index = NoBicolor

-- Construtor
function NoBicolor.new(elemento)
    local self = setmetatable({}, NoBicolor)

    self.elemento = elemento
    self.esq = nil
    self.dir = nil
    self.cor = true

    return self
end

-- Métodos Públicos
function NoBicolor.isVermelho(i)
    return i ~= nil and i.cor == true
end

return NoBicolor
