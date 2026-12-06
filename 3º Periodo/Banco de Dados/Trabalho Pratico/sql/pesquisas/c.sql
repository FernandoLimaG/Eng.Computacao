SELECT p.nome,
       f.curso,
       e.descricao_evento,
       e.data_evento,
       es.quantidade_horas
    FROM profissional p
    JOIN escala es ON es.id_profissional = p.matricula
    JOIN evento e ON e.id_evento = es.id_evento
    JOIN formatura f ON f.id_formatura = e.id_formatura
    WHERE f.curso LIKE 'Engenharia%'
        AND e.data_evento BETWEEN '2026-07-01' AND '2026-12-31'
    ORDER BY e.data_evento ASC;
