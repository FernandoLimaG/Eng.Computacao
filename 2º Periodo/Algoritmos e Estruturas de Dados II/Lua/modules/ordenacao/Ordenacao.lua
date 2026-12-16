local Ordenacao = {}

-- Validação de entrada
local function validar(vetor)
    return vetor ~= nil and #vetor > 2
end

-- Swap
local function swap(v,i,j)
    local tmp = v[i]
    v[i] = v[j]
    v[j] = tmp
end

--[[ ===== Métodos Auxiliares Heap Sort ===== ]]--
local function heapify(v,i,tam)
    local maior = i
    local esq = 2*i
    local dir = 2*i+1

    if esq <= tam and v[esq] > v[maior] then
        maior = esq
    end

    if dir <= tam and v[dir] > v[maior] then
        maior = dir
    end

    if maior ~= i then
        swap(v,i,maior)
        heapify(v,maior,tam)
    end
end

local function construir(v)
    for i=math.floor(#v/2),1,-1 do
        heapify(v,i,#v)
    end
end

local function reconstruir(v,tam)
    heapify(v,1,tam)
end

--[[ ===== Métodos Auxiliares Merge Sort ===== ]]--
local function intercalar(v,esq,meio,dir)
    local esquerda = {}
    local direita = {}

    for i=esq,meio do
        esquerda[#esquerda+1] = v[i]
    end

    for i=meio+1,dir do
        direita[#direita+1] = v[i]
    end

    local i = 1
    local j = 1
    local k = esq

    while i <= #esquerda and j <= #direita do
        if esquerda[i] <= direita[j] then
            v[k] = esquerda[i]
            i = i+1
        else
            v[k] = direita[j]
            j = j+1
        end
        k = k+1
    end

    while i <= #esquerda do
        v[k] = esquerda[i]
        i = i+1
        k = k+1
    end

    while j <= #direita do
        v[k] = direita[j]
        j = j+1
        k = k+1
    end
end

local function merge(v,esq,dir)
    if esq < dir then
        local meio = math.floor((esq+dir)/2)

        merge(v,esq,meio)
        merge(v,meio+1,dir)

        intercalar(v,esq,meio,dir)
    end
end

--[[ ===== Métodos Recursivos ===== ]]--
-- 1. Quick Sort
local function quick(v,esq,dir)
    local i = esq
    local j = dir
    local pivo = v[math.floor((i+j)/2)]

    while i <= j do
        while v[i] < pivo do i = i+1 end
        while v[j] > pivo do j = j-1 end

        if i <= j then
            swap(v,i,j)
            i = i+1
            j = j-1
        end
    end

    if dir > i then quick(v,i,dir) end
    if esq < j then quick(v,esq,j) end
end

--[[ ===== Métodos Iterativos ===== ]]--
-- Bubble Sort
function Ordenacao.bubblesort(original)
    if not validar(original) then
        error("Vetor inválido",0)
    end

    local vetor = {table.unpack(original)}

    for i=1,#vetor-1 do
        local trocou = false
        for j=1,#vetor-i do
            if vetor[j] > vetor[j+1] then
                swap(vetor,j,j+1)
                trocou = true
            end
        end

        if not trocou then break end
    end

    return vetor
end

-- Selection Sort
function Ordenacao.selectionsort(original)
    if not validar(original) then
        error("Vetor inválido",0)
    end

    local vetor = {table.unpack(original)}

    for i=1,#vetor-1 do
        local menor = i
        for j=i+1,#vetor do
            if vetor[j] < vetor[menor] then
                menor = j
            end
        end

        swap(vetor,i,menor)
    end

    return vetor
end

-- Insertion Sort
function Ordenacao.insertionsort(original)
    if not validar(original) then
        error("Vetor inválido",0)
    end

    local vetor = {table.unpack(original)}

    for i=2,#vetor do
        local j = i-1
        local chave = vetor[i]

        while j >= 1 and vetor[j] > chave do
            vetor[j+1] = vetor[j]
            j = j-1
        end
        vetor[j+1] = chave
    end

    return vetor
end

-- Heap Sort
function Ordenacao.heapsort(original)
    if not validar(original) then
        error("Vetor inválido",0)
    end

    local vetor = {table.unpack(original)}

    construir(vetor)

    for i=#vetor,2,-1 do
        swap(vetor,1,i)
        reconstruir(vetor,i-1)
    end

    return vetor
end

-- Merge Sort
function Ordenacao.mergesort(original)
    if not validar(original) then
        error("Vetor inválido",0)
    end

    local vetor = {table.unpack(original)}

    merge(vetor,1,#vetor)

    return vetor
end

-- Quick Sort
function Ordenacao.quicksort(original)
    if not validar(original) then
        error("Vetor inválido",0)
    end

    local vetor = {table.unpack(original)}

    quick(vetor,1,#vetor)

    return vetor
end

return Ordenacao
