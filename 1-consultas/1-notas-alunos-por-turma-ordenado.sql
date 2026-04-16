-- Liste as notas dos alunos por turma, ordenado pelo nome da disciplina (ordem alfabética) e também ordenado maior nota para a menor.

select * from notas;

select * from matriculas;

select * from turmas;

select * from disciplinas;

select d.nome, t.semestre, a.nome, n.nota
from notas n
join matriculas m on n.matricula_id = m.id
join alunos a on m.aluno_id = a.id
join turmas t on m.turma_id = t.id
join disciplinas d on t.disciplina_id = d.id
order by d.nome asc, n.nota desc;