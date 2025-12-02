-- DDL_CreateTables.sql

-- 1. Criação do Esquema (Opcional, dependendo do ambiente)
-- CREATE DATABASE mecanica_total;
-- USE mecanica_total;

-- 2. Tabela FORNECEDOR (Entidade principal)
CREATE TABLE FORNECEDOR (
    ID_Fornecedor INT PRIMARY KEY,
    Nome_Fantasia VARCHAR(100) NOT NULL,
    CNPJ VARCHAR(18) UNIQUE NOT NULL,
    Telefone_Contato VARCHAR(20)
);

-- 3. Tabela MECANICO (Entidade principal)
CREATE TABLE MECANICO (
    ID_Mecanico INT PRIMARY KEY,
    Nome VARCHAR(100) NOT NULL,
    Especialidade VARCHAR(50),
    Contato VARCHAR(100)
);

-- 4. Tabela CLIENTE (Entidade principal)
CREATE TABLE CLIENTE (
    ID_Cliente INT PRIMARY KEY,
    Nome VARCHAR(100) NOT NULL,
    CPF_CNPJ VARCHAR(18) UNIQUE NOT NULL,
    Telefone VARCHAR(20),
    Email VARCHAR(100),
    Endereco VARCHAR(255)
);

-- 5. Tabela VEICULO (Relacionamento 1:N com CLIENTE)
CREATE TABLE VEICULO (
    Placa VARCHAR(7) PRIMARY KEY,
    Marca VARCHAR(50) NOT NULL,
    Modelo VARCHAR(50) NOT NULL,
    Ano INT,
    Cor VARCHAR(30),
    KM_Atual INT,
    ID_Cliente INT NOT NULL,
    FOREIGN KEY (ID_Cliente) REFERENCES CLIENTE(ID_Cliente)
);

-- 6. Tabela ORDEM_SERVICO (OS) (Relacionamento 1:N com VEICULO)
CREATE TABLE ORDEM_SERVICO (
    ID_OS INT PRIMARY KEY,
    Data_Abertura DATE NOT NULL,
    Data_Fechamento DATE,
    Status_OS VARCHAR(50) NOT NULL,
    Reclamacao_Cliente TEXT,
    Nivel_Combustivel INT CHECK (Nivel_Combustivel >= 0 AND Nivel_Combustivel <= 100),
    Valor_Total DECIMAL(10, 2) DEFAULT 0.00,
    Placa_Veiculo VARCHAR(7) NOT NULL,
    FOREIGN KEY (Placa_Veiculo) REFERENCES VEICULO(Placa)
);

-- 7. Tabela PECA (Entidade principal - Relacionamento 1:N com FORNECEDOR)
CREATE TABLE PECA (
    ID_Peca INT PRIMARY KEY,
    Nome_Peca VARCHAR(100) NOT NULL,
    Descricao TEXT,
    Preco_Unitario DECIMAL(10, 2) NOT NULL,
    Estoque_Atual INT DEFAULT 0,
    Estoque_Minimo INT DEFAULT 5,
    ID_Fornecedor INT,
    FOREIGN KEY (ID_Fornecedor) REFERENCES FORNECEDOR(ID_Fornecedor)
);

-- 8. Tabela SERVICO (Mão de Obra) (Entidade principal)
CREATE TABLE SERVICO (
    ID_Servico INT PRIMARY KEY,
    Descricao_Servico VARCHAR(100) NOT NULL,
    Preco_Mao_Obra DECIMAL(10, 2) NOT NULL
);

-- 9. Tabela Associativa OS_PECA (Resolve o relacionamento N:N entre OS e PECA)
CREATE TABLE OS_PECA (
    ID_OS INT NOT NULL,
    ID_Peca INT NOT NULL,
    Quantidade_Usada INT NOT NULL,
    Preco_Unitario_Venda DECIMAL(10, 2) NOT NULL,
    PRIMARY KEY (ID_OS, ID_Peca),
    FOREIGN KEY (ID_OS) REFERENCES ORDEM_SERVICO(ID_OS),
    FOREIGN KEY (ID_Peca) REFERENCES PECA(ID_Peca)
);

-- 10. Tabela Associativa OS_SERVICO (Resolve o relacionamento N:N entre OS e SERVICO, e armazena o MECANICO responsável)
CREATE TABLE OS_SERVICO (
    ID_OS INT NOT NULL,
    ID_Servico INT NOT NULL,
    ID_Mecanico INT,
    Horas_Trabalhadas DECIMAL(5, 2),
    PRIMARY KEY (ID_OS, ID_Servico),
    FOREIGN KEY (ID_OS) REFERENCES ORDEM_SERVICO(ID_OS),
    FOREIGN KEY (ID_Servico) REFERENCES SERVICO(ID_Servico),
    FOREIGN KEY (ID_Mecanico) REFERENCES MECANICO(ID_Mecanico)
);