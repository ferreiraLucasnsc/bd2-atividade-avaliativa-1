-- Liste os professores e a média das notas dos alunos em suas turmas.

select * from professores;

select * from turmas;

select * from disciplinas;

select * from cursos;

select * from matriculas;

select * from notas;

select p.nome, t.id, avg(n.nota) as "Média de Notas"
from notas n
join matriculas m on n.matricula_id = m.id
join turmas t on m.turma_id = t.id
join professores p on t.professor_id = p.id
group by (t.id);