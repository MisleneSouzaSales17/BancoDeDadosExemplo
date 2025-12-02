CREATE DATABASE EcommerceDB;
CREATE TABLE Cliente (
    ClienteID INT PRIMARY KEY AUTO_INCREMENT, -- MySQL
    -- Para PostgreSQL: SERIAL PRIMARY KEY
    -- Para SQL Server: INT IDENTITY(1,1) PRIMARY KEY
    Nome VARCHAR(100) NOT NULL,
    Email VARCHAR(100) NOT NULL UNIQUE,
    CPF_CNPJ VARCHAR(20) NOT NULL UNIQUE,
    DataCadastro DATE NOT NULL
); cliente
INSERT INTO Cliente (Nome, Email, CPF_CNPJ, DataCadastro)
VALUES
('Maria Silva', 'maria@email.com', '123.456.789-00', '2025-12-01'),
('João Souza', 'joao@email.com', '987.654.321-00', '2025-12-02');cliente
SELECT colunas
FROM tabela1
JOIN tabela2 ON tabela1.coluna = tabela2.coluna
SELECT p.PedidoID, c.Nome, p.DataPedido, p.Status
FROM Pedido p
INNER JOIN Cliente c ON p.ClienteID = c.ClienteID;cliente