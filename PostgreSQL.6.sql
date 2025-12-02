CREATE TABLE Pagamento (
    PagamentoID INT PRIMARY KEY AUTO_INCREMENT,
    PedidoID INT NOT NULL,
    DataPagamento DATETIME NOT NULL,
    Valor DECIMAL(10,2) NOT NULL,
    FormaPagamento VARCHAR(30) NOT NULL,
    Status VARCHAR(20) NOT NULL DEFAULT 'Aguardando',
    FOREIGN KEY (PedidoID) REFERENCES Pedido(PedidoID)
        ON DELETE CASCADE
);cliente
INSERT INTO Pagamento (PedidoID, DataPagamento, Valor, FormaPagamento, Status)
VALUES (1, '2025-12-02 10:05:00', 3660.00, 'Cartão de Crédito', 'Pago');cliente