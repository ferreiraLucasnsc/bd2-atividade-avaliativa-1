-- Liste o nome dos professores e a quantidade de turmas que cada um ministra.

select * from turmas;
select * from professores;

select p.nome, count(t.id)
from professores p
join turmas t on t.professor_id = p.id
group by p.id;