INSERT INTO organizadores (nome, email, telefone)
VALUES
('Caique Marques', 'caique@email.com', '11999990001'),
('Leonardo Gonçalves', 'leonardo@email.com', '11999990002');

INSERT INTO local_evento
(nome, endereco, cidade, capacidade)
VALUES
('Centro de Eventos', 'Rua Narciso, 100', 'Mogi das Cruzes', 1000),
('Espaço Cultural', 'Avenida Brasil, 200', 'Mogi das Cruzes', 500);

INSERT INTO tipo_evento (nome, descricao, data_evento, id_organizadores, id_local) VALUES
('Festival de Música', 'Evento musical', '2026-05-20 18:00:00', 1, 1),
('Evento de Tecnologia', 'Evento de tecnologia', '2026-06-15 09:00:00', 2, 2),
('Show de Rock', 'Festival de rock', '2026-07-15 19:00:00', 1, 1),
('Feira de Tecnologia', 'Exposição tecnológica', '2026-08-10 09:00:00', 2, 2),
('Festival Gastronômico', 'Evento de gastronomia', '2026-08-20 12:00:00', 1, 1),
('Palestra de Tecnologia', 'Palestra sobre inovação', '2026-09-05 14:00:00', 2, 2),
('Feira de Empreendedorismo', 'Encontro de empreendedores', '2026-09-12 10:00:00', 1, 1),
('Festival de Dança', 'Apresentações de dança', '2026-10-18 18:00:00', 2, 2),
('Exposição de Arte', 'Exposição artística', '2026-11-22 15:00:00', 1, 1),
('Congresso de Informática', 'Congresso de tecnologia', '2026-12-20 08:00:00', 2, 2);

INSERT INTO lotes_ingresso (nome, quantidade, preco, data_inicio, data_fim, id_evento) VALUES
('Primeiro Lote', 200, 50.00, '2026-01-01', '2026-03-01', 1),
('Segundo Lote', 300, 70.00, '2026-03-02', '2026-05-01', 1),
('Lote Promocional', 150, 40.00, '2026-01-01', '2026-05-01', 2),
('Lote Inicial', 100, 60.00, '2026-06-01', '2026-07-10', 3),
('Lote Inicial', 100, 50.00, '2026-06-01', '2026-08-05', 4),
('Lote Inicial', 150, 40.00, '2026-06-01', '2026-08-15', 5),
('Lote Inicial', 100, 30.00, '2026-07-01', '2026-09-01', 6),
('Lote Inicial', 120, 45.00, '2026-07-01', '2026-09-05', 7),
('Lote Inicial', 100, 35.00, '2026-08-01', '2026-10-10', 8),
('Lote Inicial', 80, 25.00, '2026-09-01', '2026-11-15', 9),
('Lote Inicial', 200, 70.00, '2026-10-01', '2026-12-15', 10);

INSERT INTO tipo_ingresso
(nome, descricao, id_lote)
VALUES
('Inteira', 'Ingresso inteiro', 1),
('Meia-entrada', 'Ingresso meia-entrada', 1),
('Inteira', 'Ingresso inteiro', 2),
('Inteira', 'Ingresso inteiro', 3),
('Inteira', 'Ingresso inteiro', 4),
('Inteira', 'Ingresso inteiro', 5),
('Inteira', 'Ingresso inteiro', 6),
('Inteira', 'Ingresso inteiro', 7),
('Inteira', 'Ingresso inteiro', 8),
('Inteira', 'Ingresso inteiro', 9),
('Inteira', 'Ingresso inteiro', 10),
('Inteira', 'Ingresso inteiro', 11);

INSERT INTO clientes
(nome, email, cpf, telefone)
VALUES
('Joaquim', 'joa@email.com', '123.456.789-00', '11988880001'),
('Ana', 'ana@email.com', '987.654.321-00', '11988880002'),
('Pedro', 'pedro@email.com', '111.222.333-44', '11988880003'),
('Mariana', 'mariana@email.com', '222.333.444-55', '11988880004'),
('Lucas', 'lucas@email.com', '333.444.555-66', '11988880005'),
('Gabriel', 'gabriel@email.com', '444.555.666-77', '11988880006'),
('Juliana', 'juliana@email.com', '555.666.777-88', '11988880007'),
('Rafael', 'rafael@email.com', '666.777.888-99', '11988880008'),
('Beatriz', 'beatriz@email.com', '777.888.999-00', '11988880009'),
('Felipe', 'felipe@email.com', '888.999.000-11', '11988880010');


INSERT INTO pedidos
(status, id_cliente, id_evento)
VALUES
('Pendente', 1, 1),
('Pendente', 2, 1),
('Pendente', 3, 2),
('Pendente', 4, 3),
('Pendente', 5, 4),
('Pendente', 6, 5),
('Pendente', 7, 6),
('Pendente', 8, 7),
('Pendente', 9, 8),
('Pendente', 10, 9);


INSERT INTO item_pedido
(quantidade, preco_unitario, id_pedido, id_tipo)
VALUES
(2, 50.00, 1, 1),
(1, 50.00, 2, 1),
(2, 40.00, 3, 4),
(2, 60.00, 4, 5),
(1, 50.00, 5, 6),
(2, 40.00, 6, 7),
(3, 30.00, 7, 8),
(1, 45.00, 8, 9),
(2, 35.00, 9, 10),
(1, 25.00, 10, 11);


INSERT INTO pagamento
(forma_pagamento, valor, status, id_pedido)
VALUES
('Pix', 100.00, 'Aprovado', 1),
('Cartao', 50.00, 'Pendente', 2),
('Boleto', 80.00, 'Aprovado', 3),
('Pix', 120.00, 'Pendente', 4),
('Cartao', 50.00, 'Pendente', 5),
('Boleto', 80.00, 'Pendente', 6),
('Pix', 90.00, 'Pendente', 7),
('Cartao', 45.00, 'Pendente', 8),
('Boleto', 70.00, 'Pendente', 9),
('Pix', 25.00, 'Pendente', 10);

INSERT INTO logs_auditoria (tabela, operacao, descricao, data_hora) VALUES
('pedidos', 'INSERT', 'Registro de criação do pedido 1', '2026-05-20 10:00:00'),
('pedidos', 'INSERT', 'Registro de criação do pedido 2', '2026-06-15 11:00:00'),
('pagamento', 'INSERT', 'Registro de pagamento do pedido 1', '2026-05-20 12:00:00'),
('pagamento', 'INSERT', 'Registro de pagamento do pedido 3', '2026-06-15 14:00:00'),
('lotes_ingresso', 'UPDATE', 'Alteração de preço do lote 1', '2026-06-01 09:00:00');

UPDATE clientes
SET telefone = '11977770000'
WHERE id_cliente = 1;

UPDATE lotes_ingresso
SET preco = 60.00
WHERE id_lote = 1;

DELETE FROM logs_auditoria
WHERE id_log = 999;