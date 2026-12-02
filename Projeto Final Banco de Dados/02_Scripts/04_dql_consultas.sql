-- 5. DQL 


SELECT * FROM tipo_evento;


SELECT * FROM clientes;


SELECT
    p.id_pedido,
    c.nome AS cliente,
    p.data_pedido,
    p.status
FROM pedidos p
INNER JOIN clientes c
ON p.id_cliente = c.id_cliente;


SELECT
    e.nome AS evento,
    ti.nome AS tipo_ingresso,
    SUM(ip.quantidade) AS quantidade_vendida
FROM item_pedido ip
INNER JOIN pedidos p
ON ip.id_pedido = p.id_pedido
INNER JOIN tipo_ingresso ti
ON ip.id_tipo = ti.id_tipo
INNER JOIN lotes_ingresso li
ON ti.id_lote = li.id_lote
INNER JOIN tipo_evento e
ON li.id_evento = e.id_evento
WHERE p.status = 'Pago'
GROUP BY e.nome, ti.nome;

SELECT
    pg.id_pagamento,
    c.nome AS cliente,
    pg.forma_pagamento,
    pg.valor,
    pg.status
FROM pagamento pg
INNER JOIN pedidos p
ON pg.id_pedido = p.id_pedido
INNER JOIN clientes c
ON p.id_cliente = c.id_cliente;


-- 10. TESTES DAS FUNCTIONS, PROCEDURES, VIEWS, TRIGGERS


SELECT calcular_total_pedido(1);

SELECT quantidade_itens_pedido(1);


CALL consultar_pedido(1);

CALL atualizar_status_pagamento(2, 'Aprovado');


SELECT * FROM view_eventos;

SELECT * FROM view_pedidos;


UPDATE pagamento
SET status = 'Recusado'
WHERE id_pagamento = 2;

UPDATE pedidos
SET status = 'Cancelado'
WHERE id_pedido = 2;

SELECT * FROM logs_auditoria;



-- 11. FINAL


SHOW TABLES;

SELECT * FROM organizadores;
SELECT * FROM local_evento;
SELECT * FROM tipo_evento;
SELECT * FROM lotes_ingresso;
SELECT * FROM tipo_ingresso;
SELECT * FROM clientes;
SELECT * FROM pedidos;
SELECT * FROM item_pedido;
SELECT * FROM pagamento;
SELECT * FROM logs_auditoria;