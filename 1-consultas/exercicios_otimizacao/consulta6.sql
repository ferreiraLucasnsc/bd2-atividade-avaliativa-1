-- CONSULTA ORIGINAL:

explain analyze select d.nome, COUNT(a.id) as "Alunos Matriculados"
from turmas t
join matriculas m on m.turma_id = t.id
join disciplinas d on d.id = t.disciplina_id
join alunos a on a.id = m.aluno_id
group by t.id;

-- OTIMIZAÇÃO: REMOÇÃO DE JOINS

explain analyze SELECT d.nome, COUNT(m.aluno_id) as "Alunos Matriculados"
FROM turmas t
JOIN matriculas m ON m.turma_id = t.id
JOIN disciplinas d ON d.id = t.disciplina_id
GROUP BY t.id;