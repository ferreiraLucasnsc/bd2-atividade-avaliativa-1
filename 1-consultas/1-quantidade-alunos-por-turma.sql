-- Liste o nome das turmas e a quantidade de alunos matriculados em cada uma delas.

select * from matriculas;
select * from turmas;
select * from alunos;
select * from disciplinas;

select d.nome, COUNT(a.id) as "Alunos Matriculados"
from turmas t
join matriculas m on m.turma_id = t.id
join disciplinas d on d.id = t.disciplina_id
join alunos a on a.id = m.aluno_id
group by t.id;