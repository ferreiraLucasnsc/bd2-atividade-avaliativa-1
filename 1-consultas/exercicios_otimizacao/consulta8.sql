-- CONSULTA ORIGINAL:

explain analyze select p.nome, count(t.id)
from professores p
join turmas t on t.professor_id = p.id
group by p.id;

-- OTIMIZAÇÃO: NÃO NECESSÁRIA