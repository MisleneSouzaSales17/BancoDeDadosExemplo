CREATE TABLE Produto (
    ProdutoID INT PRIMARY KEY AUTO_INCREMENT,
    Nome VARCHAR(100) NOT NULL,
    Descricao TEXT,
    Preco DECIMAL(10,2) NOT NULL CHECK (Preco > 0),
    Estoque INT NOT NULL DEFAULT 0,
    CategoriaID INT NOT NULL,
    FornecedorID INT,
    FOREIGN KEY (CategoriaID) REFERENCES Categoria(CategoriaID),
    FOREIGN KEY (FornecedorID) REFERENCES F
  INSERT INTO Pedido (ClienteID, DataPedido, Status, EnderecoEntregaID)
VALUES (1, '2025-12-02 10:00:00', 'Pendente', 1);

INSERT INTO ItemPedido (PedidoID, ProdutoID, Quantidade, PrecoUnitario)
VALUES (1, 1, 1, 3500.00), (1, 2, 2, 80.00);clienteornecedor(FornecedorID)
);cliente