SELECT b.nome, COUNT(cb.id_cardapio) AS qtd_cardapios
    FROM buffet b
    JOIN cardapio_buffet cb ON cb.cnpj_buffet = b.cnpj
    GROUP BY b.cnpj, b.nome
    HAVING COUNT(cb.id_cardapio) > 2
    ORDER BY qtd_cardapios DESC;
