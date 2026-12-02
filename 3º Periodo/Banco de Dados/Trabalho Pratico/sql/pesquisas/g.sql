SELECT p.nome, p.salario
    FROM profissional p
    WHERE p.salario > (
        SELECT AVG(salario)
            FROM profissional
    )
    ORDER BY p.salario DESC;
