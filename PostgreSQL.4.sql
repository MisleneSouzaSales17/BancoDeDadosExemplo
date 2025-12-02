CREATE TABLE Pedido (
    PedidoID INT PRIMARY KEY AUTO_INCREMENT,
    ClienteID INT NOT NULL,
    DataPedido DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    Status VARCHAR(20) NOT NULL DEFAULT 'Pendente',
    EnderecoEntregaID INT NOT NULL,
    FOREIGN KEY (ClienteID) REFERENCES Cliente(ClienteID),
    FOREIGN KEY (EnderecoEntregaID) REFERENCES Endereco(EnderecoID)
);cliente
SELECT c.Nome, p.PedidoID, p.DataPedido
FROM Cliente c
LEFT JOIN Pedido p ON c.ClienteID = p.ClienteID;cliente
SELECT c.Nome, COUNT(p.PedidoID) AS TotalPedidos
FROM Cliente c
LEFT JOIN Pedido p ON c.ClienteID = p.ClienteID
GROUP BY c.Nome
HAVING COUNT(p.PedidoID) > 0;cliente