-- Liste os semestres existentes e a quantidade total de matrículas em cada semestre.

select * from turmas;
select * from disciplinas;
select * from cursos;
select * from matriculas;

select t.semestre, count(m.id)
from matriculas m
join turmas t on m.turma_id = t.id
group by t.semestre;