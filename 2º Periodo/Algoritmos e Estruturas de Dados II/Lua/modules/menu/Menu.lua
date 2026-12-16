local Seletores = require("modules.menu.Seletores")
local Estruturas = require("modules.menu.Estruturas")

local Menu = {}

function Menu.executar()
    local op
    local sucesso,resultado

    while true do
        op = Seletores.menu_principal()

        print()

        if op == 0 then
            break

        elseif op == 1 then
            sucesso,resultado = pcall(Estruturas.lineares)

        elseif op == 2 then
            sucesso,resultado = pcall(Estruturas.flexiveis)

        elseif op == 3 then
            sucesso,resultado = pcall(Estruturas.arvores)

        elseif op == 4 then
            sucesso,resultado = pcall(Estruturas.tabelas)

        elseif op == 5 then
            sucesso,resultado = pcall(Estruturas.ordenacao)

        else
            sucesso = true
            print("Opção inválida\n")
        end

        if not sucesso then
            print(resultado)
        end

    end

    print("FIM DO PROGRAMA")
end

return Menu
