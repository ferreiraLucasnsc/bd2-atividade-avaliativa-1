-- CONSULTA ORIGINAL:

explain ANALYZE
select d.nome, AVG(n.nota) as "Média de Notas"
from notas n
join matriculas m on n.matricula_id = m.id
join turmas t on m.turma_id = t.id
join alunos a on m.aluno_id = a.id
join disciplinas d on t.disciplina_id = d.id
GROUP BY (disciplina_id);

-- OTIMIZAÇÃO: INVERTER A ORDEM DE PENSAMENTO (SUBQUERIES)

explain ANALYZE
SELECT d.nome, medias_por_disciplina.media_nota AS "Média de Notas"
FROM (
    SELECT t.disciplina_id, AVG(n.nota) as media_nota
    FROM notas n
    JOIN matriculas m ON n.matricula_id = m.id
    JOIN turmas t ON m.turma_id = t.id
    GROUP BY t.disciplina_id
) AS medias_por_disciplina
JOIN disciplinas d ON medias_por_disciplina.disciplina_id = d.id;