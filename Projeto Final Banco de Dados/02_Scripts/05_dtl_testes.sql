USE plataforma_eventos;

START TRANSACTION;

UPDATE clientes
SET telefone = '11966660000'
WHERE id_cliente = 1;

SELECT * FROM clientes
WHERE id_cliente = 1;

COMMIT;


START TRANSACTION;

UPDATE lotes_ingresso
SET preco = 75.00
WHERE id_lote = 1;

SELECT * FROM lotes_ingresso
WHERE id_lote = 1;

ROLLBACK;

SELECT * FROM lotes_ingresso
WHERE id_lote = 1;