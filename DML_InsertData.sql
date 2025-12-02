-- DML_InsertData.sql

-- Fornecedores
INSERT INTO FORNECEDOR (ID_Fornecedor, Nome_Fantasia, CNPJ, Telefone_Contato) VALUES
(1, 'Pecas Express', '11.111.111/0001-01', '5511987654321'),
(2, 'Lubrificantes Total', '22.222.222/0001-02', '5511998765432');

-- Mecânicos
INSERT INTO MECANICO (ID_Mecanico, Nome, Especialidade, Contato) VALUES
(101, 'João Souza', 'Motor/Transmissão', 'joao.s@mecanicatotal.com'),
(102, 'Maria Silva', 'Freios/Suspensão', 'maria.s@mecanicatotal.com');

-- Clientes
INSERT INTO CLIENTE (ID_Cliente, Nome, CPF_CNPJ, Telefone, Email, Endereco) VALUES
(201, 'Carlos Oliveira', '123.456.789-00', '5511912345678', 'carlos.o@email.com', 'Rua A, 100'),
(202, 'Ana Paula Santos', '987.654.321-00', '5511900001111', 'ana.paula@email.com', 'Av B, 250');

-- Veículos
INSERT INTO VEICULO (Placa, Marca, Modelo, Ano, Cor, KM_Atual, ID_Cliente) VALUES
('ABC1234', 'Ford', 'Ka', 2020, 'Preto', 75000, 201),
('XYZ5678', 'Fiat', 'Palio', 2015, 'Vermelho', 120000, 202);

-- Peças
INSERT INTO PECA (ID_Peca, Nome_Peca, Descricao, Preco_Unitario, Estoque_Atual, Estoque_Minimo, ID_Fornecedor) VALUES
(301, 'Pastilha de Freio', 'Jogo pastilhas dianteiras', 85.00, 50, 10, 1),
(302, 'Oleo 5W30', 'Oleo lubrificante sintético', 35.00, 150, 30, 2);

-- Serviços (Mão de Obra)
INSERT INTO SERVICO (ID_Servico, Descricao_Servico, Preco_Mao_Obra) VALUES
(401, 'Troca de Pastilha', 120.00),
(402, 'Troca de Oleo e Filtro', 80.00);

-- Ordens de Serviço (OS)
INSERT INTO ORDEM_SERVICO (ID_OS, Data_Abertura, Data_Fechamento, Status_OS, Reclamacao_Cliente, Nivel_Combustivel, Valor_Total, Placa_Veiculo) VALUES
(501, '2025-11-25', '2025-11-26', 'Concluída', 'Barulho no freio dianteiro', 50, 290.00, 'ABC1234'),
(502, '2025-12-01', NULL, 'Em Execução', 'Troca de óleo de rotina', 80, 0.00, 'XYZ5678');

-- Itens da OS (OS_PECA e OS_SERVICO)
INSERT INTO OS_PECA (ID_OS, ID_Peca, Quantidade_Usada, Preco_Unitario_Venda) VALUES
(501, 301, 1, 85.00), -- 1 Pastilha de Freio para OS 501
(502, 302, 4, 35.00); -- 4L de Óleo 5W30 para OS 502

INSERT INTO OS_SERVICO (ID_OS, ID_Servico, ID_Mecanico, Horas_Trabalhadas) VALUES
(501, 401, 101, 1.5), -- Troca de Pastilha (Serviço 401) por João (101) na OS 501
(502, 402, 102, 1.0); -- Troca de Óleo (Serviço 402) por Maria (102) na OS 502