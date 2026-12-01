
CREATE DATABASE plataforma_eventos;
USE plataforma_eventos;

-
-- 1. DDL 


CREATE TABLE organizadores (
    id_organizadores INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    telefone VARCHAR(20)
);

CREATE TABLE local_evento (
    id_local INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    endereco VARCHAR(200) NOT NULL,
    cidade VARCHAR(100) NOT NULL,
    capacidade INT NOT NULL
);

CREATE TABLE tipo_evento (
    id_evento INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(150) NOT NULL,
    descricao TEXT,
    data_evento DATETIME NOT NULL,
    id_organizadores INT NOT NULL,
    id_local INT NOT NULL,
    FOREIGN KEY (id_organizadores)
        REFERENCES organizadores(id_organizadores),
    FOREIGN KEY (id_local)
        REFERENCES local_evento(id_local)
);

CREATE TABLE lotes_ingresso (
    id_lote INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    quantidade INT NOT NULL,
    preco DECIMAL(10,2) NOT NULL,
    data_inicio DATE,
    data_fim DATE,
    id_evento INT NOT NULL,
    FOREIGN KEY (id_evento)
        REFERENCES tipo_evento(id_evento),
    CHECK (quantidade > 0),
    CHECK (preco >= 0)
);

CREATE TABLE tipo_ingresso (
    id_tipo INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    descricao VARCHAR(200),
    id_lote INT NOT NULL,
    FOREIGN KEY (id_lote)
        REFERENCES lotes_ingresso(id_lote)
);

CREATE TABLE clientes (
    id_cliente INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    cpf VARCHAR(14) NOT NULL UNIQUE,
    telefone VARCHAR(20)
);

CREATE TABLE pedidos (
    id_pedido INT AUTO_INCREMENT PRIMARY KEY,
    data_pedido DATETIME DEFAULT CURRENT_TIMESTAMP,
    status ENUM('Pendente', 'Pago', 'Cancelado')
        DEFAULT 'Pendente',
    id_cliente INT NOT NULL,
    id_evento INT NOT NULL,
    FOREIGN KEY (id_cliente)
        REFERENCES clientes(id_cliente),
    FOREIGN KEY (id_evento)
        REFERENCES tipo_evento(id_evento)
);

CREATE TABLE item_pedido (
    id_item INT AUTO_INCREMENT PRIMARY KEY,
    quantidade INT NOT NULL,
    preco_unitario DECIMAL(10,2) NOT NULL,
    id_pedido INT NOT NULL,
    id_tipo INT NOT NULL,
    FOREIGN KEY (id_pedido)
        REFERENCES pedidos(id_pedido),
    FOREIGN KEY (id_tipo)
        REFERENCES tipo_ingresso(id_tipo),
    CHECK (quantidade > 0),
    CHECK (preco_unitario >= 0)
);

CREATE TABLE pagamento (
    id_pagamento INT AUTO_INCREMENT PRIMARY KEY,
    forma_pagamento ENUM('Pix', 'Cartao', 'Boleto') NOT NULL,
    valor DECIMAL(10,2) NOT NULL,
    status ENUM('Pendente', 'Aprovado', 'Recusado')
        DEFAULT 'Pendente',
    data_pagamento DATETIME DEFAULT CURRENT_TIMESTAMP,
    id_pedido INT NOT NULL UNIQUE,
    FOREIGN KEY (id_pedido)
        REFERENCES pedidos(id_pedido)
);

CREATE TABLE logs_auditoria (
    id_log INT AUTO_INCREMENT PRIMARY KEY,
    tabela VARCHAR(100) NOT NULL,
    operacao VARCHAR(50) NOT NULL,
    descricao TEXT,
    data_hora DATETIME DEFAULT CURRENT_TIMESTAMP
);


-- 2. DDL: ÍNDICES


CREATE INDEX idx_evento_data
ON tipo_evento(data_evento);

CREATE INDEX idx_pedido_cliente
ON pedidos(id_cliente);

CREATE INDEX idx_pedido_evento
ON pedidos(id_evento);

CREATE INDEX idx_pagamento_status
ON pagamento(status);

CREATE INDEX idx_lote_evento
ON lotes_ingresso(id_evento);
