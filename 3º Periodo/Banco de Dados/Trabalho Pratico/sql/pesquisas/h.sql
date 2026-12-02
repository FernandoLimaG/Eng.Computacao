SELECT e.descricao_evento, f.curso, e.num_convidados
    FROM evento e
    INNER JOIN formatura f ON e.id_formatura = f.id_formatura
    WHERE e.num_convidados > (
        SELECT AVG(e2.num_convidados)
            FROM evento e2
            WHERE e2.id_formatura = e.id_formatura
    )
    ORDER BY e.num_convidados DESC;
