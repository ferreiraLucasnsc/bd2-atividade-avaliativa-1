-- CONSULTA ORIGINAL:

use escola;

explain analyze select a.nome, n.nota
from notas n
join matriculas m on n.matricula_id = m.id
join alunos a on m.aluno_id = a.id
WHERE (n.nota <= 5.0);

-- OTIMIZAÇÃO: CRIAÇÃO DE ÍNDICE

create index idx_notas_valor on notas(nota);
explain analyze select a.nome, n.nota
from notas n
join matriculas m on n.matricula_id = m.id
join alunos a on m.aluno_id = a.id
WHERE (n.nota <= 5.0);