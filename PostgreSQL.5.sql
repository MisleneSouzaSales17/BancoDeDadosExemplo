CREATE TABLE ItemPedido (
    ItemPedidoID INT PRIMARY KEY AUTO_INCREMENT,
    PedidoID INT NOT NULL,
    ProdutoID INT NOT NULL,
    Quantidade INT NOT NULL CHECK (Quantidade > 0),
    PrecoUnitario DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (PedidoID) REFERENCES Pedido(PedidoID)
        ON DELETE CASCADE,
    FOREIGN KEY (ProdutoID) REFERENCES Produto(ProdutoID)
);cliente
SELECT c.Nome, p.PedidoID, p.DataPedido
FROM Cliente c
RIGHT JOIN Pedido p ON c.ClienteID = p.ClienteID;cliente