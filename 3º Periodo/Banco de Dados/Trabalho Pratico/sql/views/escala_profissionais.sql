CREATE VIEW vw_escala_profissionais AS
SELECT p.matricula,
       p.nome AS nome_profissional,
       tp.id_tipo,
       tp.descrição_tipo AS tipo_profissional,
       e.id_evento,
       e.descricao_evento,
       e.data_evento,
       f.curso,
       es.quantidade_horas
    FROM profissional p
    INNER JOIN tipo_profissional tp ON p.id_tipo = tp.id_tipo
    INNER JOIN escala es ON p.matricula = es.id_profissional
    INNER JOIN evento e ON es.id_evento = e.id_evento
    INNER JOIN formatura f ON e.id_formatura = f.id_formatura;
