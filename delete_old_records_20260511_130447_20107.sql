-- Consulta SQL para excluir registros antigos
-- Tabela: sua_tabela
-- Critério: registros com data anterior a 90 dias

DELETE FROM sua_tabela
WHERE data_criacao < CURRENT_DATE - INTERVAL '90 days';

-- Nota: Substitua 'sua_tabela' e 'data_criacao' pelos nomes reais das suas colunas.
-- Recomenda-se fazer um backup antes de executar operações de DELETE.
