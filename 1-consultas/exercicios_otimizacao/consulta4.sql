-- CONSULTA ORIGINAL:

explain analyze select t.id, avg(n.nota) as "Média das Notas"
from notas n
join matriculas m on n.matricula_id = m.id
join turmas t on m.turma_id = t.id
GROUP BY t.id
ORDER BY AVG(n.nota) desc;

-- OTIMIZAÇÃO: NÃO NECESSÁRIA