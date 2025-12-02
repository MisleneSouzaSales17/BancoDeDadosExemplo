CREATE TABLE Categoria (
    CategoriaID INT PRIMARY KEY AUTO_INCREMENT,
    Nome VARCHAR(100) NOT NULL,
    CategoriaPaiID INT,
    FOREIGN KEY (CategoriaPaiID) REFERENCES Categoria(CategoriaID)
        ON DELETE SET NULL
);cliente
INSERT INTO Categoria (Nome) VALUES ('Eletrônicos'), ('Livros');

INSERT INTO Produto (Nome, Descricao, Preco, Estoque, CategoriaID)
VALUES
('Notebook', 'Notebook Dell Inspiron', 3500.00, 10, 1),
('Livro SQL', 'Aprenda SQL do básico ao avançado', 80.00, 50, 2);cliente
SELECT c1.Nome AS Categoria, c2.Nome AS CategoriaPai
FROM Categoria c1
LEFT JOIN Categoria c2 ON c1.CategoriaPaiID = c2.CategoriaID;cliente
WITH RECURSIVE HierarquiaCategorias AS (
    SELECT CategoriaID, Nome, CategoriaPaiID, 1 AS Nivel
    FROM Categoria
    WHERE CategoriaPaiID IS NULL
    UNION ALL
    SELECT c.CategoriaID, c.Nome, c.CategoriaPaiID, hc.Nivel + 1
    FROM Categoria c
    INNER JOIN HierarquiaCategorias hc ON c.CategoriaPaiID = hc.CategoriaID
)
SELECT * FROM HierarquiaCategorias;cliente