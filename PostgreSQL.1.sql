CREATE TABLE Endereco (
    EnderecoID INT PRIMARY KEY AUTO_INCREMENT,
    ClienteID INT NOT NULL,
    Logradouro VARCHAR(150) NOT NULL,
    Numero VARCHAR(10) NOT NULL,
    Complemento VARCHAR(50),
    Bairro VARCHAR(50),
    Cidade VARCHAR(50) NOT NULL,
    Estado CHAR(2) NOT NULL,
    CEP VARCHAR(10) NOT NULL,
    TipoEndereco ENUM('Entrega', 'Cobranca') NOT NULL, -- MySQL
    -- Para PostgreSQL: CHECK (TipoEndereco IN ('Entrega', 'Cobranca'))
    -- Para SQL Server: CHECK (TipoEndereco IN ('Entrega', 'Cobranca'))
    FOREIGN KEY (ClienteID) REFERENCES Cliente(ClienteID)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);cliente
INSERT INTO Endereco (ClienteID, Logradouro, Numero, Complemento, Bairro, Cidade, Estado, CEP, TipoEndereco)
VALUES
(1, 'Rua das Flores', '100', 'Apto 101', 'Centro', 'São Paulo', 'SP', '01000-000', 'Entrega'),
(1, 'Av. Brasil', '2000', NULL, 'Jardins', 'São Paulo', 'SP', '01400-000', 'Cobranca'),
(2, 'Rua das Palmeiras', '50', NULL, 'Centro', 'Rio de Janeiro', 'RJ', '20000-000', 'Entrega');cliente