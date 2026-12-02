-- 6. VIEWS

DELIMITER $$
CREATE VIEW view_eventos AS
SELECT
    e.id_evento,
    e.nome AS evento,
    e.data_evento,
    o.nome AS organizador,
    l.nome AS local,
    l.cidade
FROM tipo_evento e
INNER JOIN organizadores o
ON e.id_organizadores = o.id_organizadores
INNER JOIN local_evento l
ON e.id_local = l.id_local;

CREATE VIEW view_pedidos AS
SELECT
    p.id_pedido,
    c.nome AS cliente,
    e.nome AS evento,
    p.data_pedido,
    p.status
FROM pedidos p
INNER JOIN clientes c
ON p.id_cliente = c.id_cliente
INNER JOIN tipo_evento e
ON p.id_evento = e.id_evento;


-- 7. FUNCTIONS


DELIMITER $$

CREATE FUNCTION calcular_total_pedido(p_id INT)
RETURNS DECIMAL(10,2)
READS SQL DATA
BEGIN
    DECLARE total DECIMAL(10,2);

    SELECT COALESCE(
        SUM(quantidade * preco_unitario), 0
    )
    INTO total
    FROM item_pedido
    WHERE id_pedido = p_id;

    RETURN total;
END$$

CREATE FUNCTION quantidade_itens_pedido(p_id INT)
RETURNS INT
READS SQL DATA
BEGIN
    DECLARE total INT;

    SELECT COALESCE(SUM(quantidade), 0)
    INTO total
    FROM item_pedido
    WHERE id_pedido = p_id;

    RETURN total;
END$$


-- 9. PROCEDURES

DELIMITER $$
CREATE PROCEDURE consultar_pedido(IN p_id INT)
BEGIN
    SELECT
        p.id_pedido,
        c.nome AS cliente,
        e.nome AS evento,
        p.status,
        calcular_total_pedido(p.id_pedido) AS valor_total,
        quantidade_itens_pedido(p.id_pedido) AS quantidade_ingressos
    FROM pedidos p
    INNER JOIN clientes c
    ON p.id_cliente = c.id_cliente
    INNER JOIN tipo_evento e
    ON p.id_evento = e.id_evento
    WHERE p.id_pedido = p_id;
END$$

CREATE PROCEDURE atualizar_status_pagamento(
    IN p_id INT,
    IN p_status VARCHAR(20)
)
BEGIN
    UPDATE pagamento
    SET status = p_status
    WHERE id_pedido = p_id;

    IF p_status = 'Aprovado' THEN
        UPDATE pedidos
        SET status = 'Pago'
        WHERE id_pedido = p_id;
    ELSEIF p_status = 'Recusado' THEN
        UPDATE pedidos
        SET status = 'Cancelado'
        WHERE id_pedido = p_id;
    END IF;
END$$


-- 9. TRIGGERS



DELIMITER $$
CREATE TRIGGER trg_auditoria_pagamento
AFTER UPDATE ON pagamento
FOR EACH ROW
BEGIN
    INSERT INTO logs_auditoria
    (tabela, operacao, descricao)
    VALUES (
        'pagamento',
        'UPDATE',
        CONCAT(
            'Pagamento ', OLD.id_pagamento,
            ': status anterior ', OLD.status,
            ' - novo status ', NEW.status
        )
    );
END$$

CREATE TRIGGER trg_auditoria_pedido
AFTER UPDATE ON pedidos
FOR EACH ROW
BEGIN
    INSERT INTO logs_auditoria
    (tabela, operacao, descricao)
    VALUES (
        'pedidos',
        'UPDATE',
        CONCAT(
            'Pedido ', OLD.id_pedido,
            ': status anterior ', OLD.status,
            ' - novo status ', NEW.status
        )
    );
END$$

DELIMITER ;
