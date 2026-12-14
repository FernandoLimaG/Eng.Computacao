local NoTrie = {}
NoTrie.__index = NoTrie

-- Construtor
function NoTrie.new(elemento)
    local self = setmetatable({}, NoTrie)

    self.elemento = elemento
    self.folha = false
    self.filhos = {}
    self.n = 0
    self.max = 257

    return self
end

function NoTrie:getFilho(elemento)
    return self.filhos[elemento]
end

function NoTrie:setFilho(filho)
    self.filhos[filho.elemento] = filho
end

function NoTrie:temFilhos()
    return self.n > 0
end

function NoTrie:removerFilho(elemento)
    if self.filhos[elemento] ~= nil then
        self.filhos[elemento] = nil
        self.n = self.n-1
    end
end

return NoTrie
