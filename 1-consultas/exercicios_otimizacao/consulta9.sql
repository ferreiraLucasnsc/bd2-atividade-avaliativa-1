-- CONSULTA ORIGINAL:

explain analyze select d.nome, count(m.id)
from disciplinas d
join turmas t on d.id = t.disciplina_id
join matriculas m on t.id = m.turma_id
group by d.id;

-- OTIMIZAÇÃO: NÃO NECESSÁRIA