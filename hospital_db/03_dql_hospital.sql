-- =====================================================
-- Hospital Geral Vida & Saude - DQL (15 consultas)
-- =====================================================
USE hospital_db;

-- 1. Farmacia: paciente, medico, data, medicamento e quantidade
SELECT p.nome_paciente, m.nome_medico, c.data_consulta, pr.medicamento, pr.quantidade
FROM prescricoes pr
INNER JOIN consultas c ON pr.id_consulta = c.id_consulta
INNER JOIN pacientes p ON c.id_paciente = p.id_paciente
INNER JOIN medicos m ON c.id_medico = m.id_medico;

-- 2. Auditoria: historico de internacoes
SELECT p.nome_paciente, q.numero_quarto, q.andar, i.data_entrada, i.valor_diaria
FROM internacoes i
INNER JOIN pacientes p ON i.id_paciente = p.id_paciente
INNER JOIN quartos q ON i.id_quarto = q.id_quarto;

-- 3. Recepcao: todos os pacientes, convenios, medicos e especialidades
SELECT p.nome_paciente, p.convenio, m.nome_medico, m.especialidade
FROM pacientes p
LEFT JOIN consultas c ON p.id_paciente = c.id_paciente
LEFT JOIN medicos m ON c.id_medico = m.id_medico;

-- 4. Coordenacao medica: prescricoes emitidas
SELECT m.nome_medico, m.especialidade, p.nome_paciente, pr.medicamento
FROM prescricoes pr
INNER JOIN consultas c ON pr.id_consulta = c.id_consulta
INNER JOIN medicos m ON c.id_medico = m.id_medico
INNER JOIN pacientes p ON c.id_paciente = p.id_paciente;

-- 5. Pacientes internados que tambem tiveram consultas (sem duplicidade)
SELECT DISTINCT p.nome_paciente, q.numero_quarto, m.nome_medico, c.data_consulta
FROM pacientes p
INNER JOIN internacoes i ON p.id_paciente = i.id_paciente
INNER JOIN quartos q ON i.id_quarto = q.id_quarto
INNER JOIN consultas c ON p.id_paciente = c.id_paciente
INNER JOIN medicos m ON c.id_medico = m.id_medico;

-- 6. Consultas, mais recentes primeiro
SELECT p.nome_paciente, m.nome_medico, c.data_consulta
FROM consultas c
INNER JOIN pacientes p ON c.id_paciente = p.id_paciente
INNER JOIN medicos m ON c.id_medico = m.id_medico
ORDER BY c.data_consulta DESC;

-- 7. Financeiro: diaria do menor para o maior
SELECT p.nome_paciente, q.numero_quarto, i.valor_diaria
FROM internacoes i
INNER JOIN pacientes p ON i.id_paciente = p.id_paciente
INNER JOIN quartos q ON i.id_quarto = q.id_quarto
ORDER BY i.valor_diaria ASC;

-- 8. Valor medio das consultas
SELECT ROUND(AVG(valor_consulta), 2) AS media_consultas
FROM consultas;

-- 9. Total arrecadado com consultas agendadas/realizadas
SELECT SUM(valor_consulta) AS total_arrecadado
FROM consultas
WHERE status_consulta IN ('Agendada', 'Realizada');

-- 10. Consultas de pacientes da familia Silva
SELECT p.nome_paciente, m.nome_medico, c.data_consulta
FROM consultas c
INNER JOIN pacientes p ON c.id_paciente = p.id_paciente
INNER JOIN medicos m ON c.id_medico = m.id_medico
WHERE p.nome_paciente LIKE '%Silva%';

-- 11. Consultas com medicos de Cardiologia
SELECT p.nome_paciente, m.nome_medico, m.especialidade
FROM consultas c
INNER JOIN pacientes p ON c.id_paciente = p.id_paciente
INNER JOIN medicos m ON c.id_medico = m.id_medico
WHERE m.especialidade LIKE '%Cardio%';

-- 12. Internacoes do 1o semestre de 2026
SELECT p.nome_paciente, q.numero_quarto, i.data_entrada
FROM internacoes i
INNER JOIN pacientes p ON i.id_paciente = p.id_paciente
INNER JOIN quartos q ON i.id_quarto = q.id_quarto
WHERE i.data_entrada BETWEEN '2026-01-01' AND '2026-06-30'
ORDER BY i.data_entrada;

-- 13. Total gasto em consultas por pacientes Unimed
SELECT p.nome_paciente, p.convenio, SUM(c.valor_consulta) AS total_gasto
FROM pacientes p
INNER JOIN consultas c ON p.id_paciente = c.id_paciente
WHERE p.convenio LIKE '%Unimed%'
GROUP BY p.id_paciente, p.nome_paciente, p.convenio
ORDER BY total_gasto DESC;

-- 14. Custo das diarias por andar, pacientes Oliveira
SELECT q.andar,
SUM(i.valor_diaria * DATEDIFF(i.data_saida, i.data_entrada)) AS custo_total
FROM internacoes i
INNER JOIN pacientes p ON i.id_paciente = p.id_paciente
INNER JOIN quartos q ON i.id_quarto = q.id_quarto
WHERE p.nome_paciente LIKE '%Oliveira%'
GROUP BY q.andar
ORDER BY q.andar ASC;

-- 15. Faturamento por especialidade cirurgica
SELECT m.especialidade, SUM(c.valor_consulta) AS total_faturado
FROM consultas c
INNER JOIN medicos m ON c.id_medico = m.id_medico
WHERE m.especialidade LIKE '%Cirurgia%'
GROUP BY m.especialidade
ORDER BY total_faturado DESC;