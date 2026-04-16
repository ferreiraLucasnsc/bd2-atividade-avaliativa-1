-- Liste cada turma e a média das notas dos alunos, ordenando da maior para a menor média.

select * from turmas;

select * from notas;

select * from matriculas;

select t.id, avg(n.nota) as "Média das Notas"
from notas n
join matriculas m on n.matricula_id = m.id
join turmas t on m.turma_id = t.id
GROUP BY t.id
ORDER BY AVG(n.nota) desc;

-- versão professor

select t.id, avg(n.nota)
from turmas as t
inner join matriculas m on m.turma_id = t.id
inner join notas n on n.matricula_id = m.id
GROUP BY t.id;