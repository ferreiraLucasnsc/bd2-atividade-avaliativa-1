-- CONSULTA ORIGINAL:

explain analyze select t.semestre, count(m.id)
from matriculas m
join turmas t on m.turma_id = t.id
group by t.semestre;

-- OTIMIZAÇÃO: NÃO NECESSÁRIA