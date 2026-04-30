-- CONSULTA ORIGINAL:
explain ANALYZE
select p.nome, t.id, avg(n.nota) as "Média de Notas"
from notas n
join matriculas m on n.matricula_id = m.id
join turmas t on m.turma_id = t.id
join professores p on t.professor_id = p.id
group by (t.id);

-- OTIMIZAÇÃO: CRIAÇÃO DE ÍNDICE DE COBERTURA

CREATE INDEX idx_n_matr_nota ON notas(matricula_id, nota);
explain analyze select p.nome, t.id, avg(n.nota) as "Média de Notas"
from notas n
join matriculas m on n.matricula_id = m.id
join turmas t on m.turma_id = t.id
join professores p on t.professor_id = p.id
group by (t.id);