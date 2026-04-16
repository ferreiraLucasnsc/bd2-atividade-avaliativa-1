-- Liste cada disciplina e a média das notas dos alunos.

select * from disciplinas;

select * from cursos;

select * from notas;

select * from matriculas;

select * from turmas;

select d.nome, AVG(n.nota) as "Média de Notas"
from notas n
join matriculas m on n.matricula_id = m.id
join turmas t on m.turma_id = t.id
join alunos a on m.aluno_id = a.id
join disciplinas d on t.disciplina_id = d.id
GROUP BY (disciplina_id);