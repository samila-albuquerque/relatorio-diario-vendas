-- 1. Criação do banco de dados e seleção para uso
CREATE DATABASE IF NOT EXISTS sistema_vendas;
USE sistema_vendas;

-- 2. Criação da tabela de compras conforme o cenário do projeto
CREATE TABLE IF NOT EXISTS compras (
    id INT AUTO_INCREMENT PRIMARY KEY,
    produto_id INT NOT NULL,
    quantidade INT NOT NULL,
    data_compra DATE NOT NULL
);

-- 3. Inserção de dados fictícios para podermos testar a procedure
INSERT INTO compras (produto_id, quantidade, data_compra) VALUES
(101, 5,  '2026-06-20'),
(102, 12, '2026-06-20'),
(101, 3,  '2026-06-21'),
(103, 8,  '2026-06-21'),
(102, 2,  '2026-06-21');

-- 4. Alteração do delimitador para criar a Procedure sem erros
DELIMITER $$

CREATE PROCEDURE RelatorioDiarioCompras()
BEGIN
    -- Consulta que agrupa por dia e soma a quantidade de produtos
    SELECT 
        data_compra AS 'Data',
        SUM(quantidade) AS 'Total de Produtos Comprados'
    FROM 
        compras
    GROUP BY 
        data_compra
    ORDER BY 
        data_compra DESC;
END $$

-- 5. Retornando o delimitador ao padrão
DELIMITER ;