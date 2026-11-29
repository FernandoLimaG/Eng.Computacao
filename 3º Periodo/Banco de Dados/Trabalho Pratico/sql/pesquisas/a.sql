SELECT
    e.descricao_evento,
    e.data_evento,
    f.curso,
    p.nome AS nome_profissional,
    tp.descrição_tipo AS tipo_profissional
FROM evento e
INNER JOIN formatura f
    ON e.id_formatura = f.id_formatura
INNER JOIN escala es
    ON e.id_evento = es.id_evento
INNER JOIN profissional p
    ON es.id_profissional = p.matricula
INNER JOIN tipo_profissional tp
    ON p.id_tipo = tp.id_tipo
ORDER BY e.data_evento ASC;
