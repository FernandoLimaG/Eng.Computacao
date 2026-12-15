local Entrada = {}

function Entrada.ler_int(str)
    local valor
    local linha

    repeat
        io.write(str)
        linha = io.read()

        if linha ~= nil then
            valor = math.tointeger(tonumber(linha))

            if valor == nil then
                print("\nxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx") 
                print("Digite um número inteiro válido.")
                print("xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx\n") 
            end
        end
    until valor ~= nil or linha == nil

    return valor
end

function Entrada.ler_string(str)
    io.write(str)
    return io.read()
end

return Entrada
