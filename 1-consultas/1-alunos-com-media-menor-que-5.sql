-- Liste os alunos que possuem média de notas menor ou igual a 5.

select * from alunos;

select * from notas;

select * from matriculas;

-- notas -> matricula -> alunos

select a.nome, n.nota
from notas n
join matriculas m on n.matricula_id = m.id
join alunos a on m.aluno_id = a.id
WHERE (n.nota <= 5.0);