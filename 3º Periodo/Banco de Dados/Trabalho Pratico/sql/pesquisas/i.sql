SELECT f.curso, f.faculdade
    FROM formatura f
    WHERE EXISTS (
        SELECT 1
            FROM evento e
            WHERE e.id_formatura = f.id_formatura
                AND e.num_convidados > 100
    );
