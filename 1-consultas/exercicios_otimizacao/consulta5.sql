-- CONSULTA ORIGINAL:
explain analyze
select d.nome, t.semestre, a.nome, n.nota
from notas n
join matriculas m on n.matricula_id = m.id
join alunos a on m.aluno_id = a.id
join turmas t on m.turma_id = t.id
join disciplinas d on t.disciplina_id = d.id
order by d.nome asc, n.nota desc;

-- OTIMIZAÇÃO: ÍNDICE COMPOSTO

CREATE INDEX idx_turmas_semestre_id_disc ON turmas(semestre, id, disciplina_id);
CREATE INDEX idx_m_turma_aluno ON matriculas(turma_id, aluno_id, id);
CREATE INDEX idx_n_matr_nota ON notas(matricula_id, nota);
explain analyze select d.nome, t.semestre, a.nome, n.nota
from notas n
join matriculas m on n.matricula_id = m.id
join alunos a on m.aluno_id = a.id
join turmas t on m.turma_id = t.id
join disciplinas d on t.disciplina_id = d.id
order by d.nome asc, n.nota desc;