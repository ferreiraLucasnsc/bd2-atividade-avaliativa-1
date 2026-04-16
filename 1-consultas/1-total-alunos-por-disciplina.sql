-- Liste o nome das disciplinas e o total de alunos matriculados em cada disciplina.

select * from disciplinas;
select * from matriculas;
select * from alunos;
select * from turmas;

select d.nome, count(m.id)
from disciplinas d
join turmas t on d.id = t.disciplina_id
join matriculas m on t.id = m.turma_id
group by d.id;