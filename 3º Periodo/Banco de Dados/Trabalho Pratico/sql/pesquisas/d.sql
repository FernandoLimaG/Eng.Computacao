SELECT
    p.nome AS profissional,
    tp.descrição_tipo AS cargo,
    e.descricao_evento AS evento,
    es.quantidade_horas
FROM profissional p
INNER JOIN tipo_profissional tp
    ON p.id_tipo = tp.id_tipo
INNER JOIN escala es
    ON p.matricula = es.id_profissional
INNER JOIN evento e
    ON es.id_evento = e.id_evento
WHERE tp.id_tipo IN ('TP01', 'TP02', 'TP04')
AND es.quantidade_horas IS NOT NULL
ORDER BY p.nome ASC;
