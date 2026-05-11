-- Consulta SQL para excluir registros antigos
-- Ajuste o nome da tabela, coluna de data e período conforme necessário

-- Exemplo 1: Excluir registros com mais de 90 dias
DELETE FROM sua_tabela
WHERE data_criacao < CURRENT_DATE - INTERVAL '90 days';

-- Exemplo 2: Excluir registros anteriores a uma data específica
-- DELETE FROM sua_tabela
-- WHERE data_criacao < '2024-01-01';

-- Exemplo 3: Excluir registros mantendo apenas os últimos N registros
-- DELETE FROM sua_tabela
-- WHERE id NOT IN (
--     SELECT id FROM (
--         SELECT id FROM sua_tabela
--         ORDER BY data_criacao DESC
--         LIMIT 1000
--     ) AS recentes
-- );

-- Nota: Sempre faça backup antes de executar operações de DELETE
-- e teste em ambiente de desenvolvimento primeiro.
