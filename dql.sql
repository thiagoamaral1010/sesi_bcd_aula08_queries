USE gestao_pedidos;

SELECT id, nome
FROM produto
ORDER BY nome ASC;

SELECT *
FROM produto
ORDER BY id DESC
LIMIT 5;

SELECT id, quantidade, valor_unitario
FROM pedido
ORDER BY valor_unitario DESC;

SELECT *
FROM pedido
ORDER BY id DESC
LIMIT 10;

SELECT p.id AS id_pedido, c.nome AS nome_cliente, p.quantidade, p.valor_unitario
FROM pedido p
INNER JOIN cliente c ON p.id_cliente = c.id;

SELECT p.id AS id_pedido, pr.nome AS nome_produto, p.quantidade, p.valor_unitario
FROM pedido p
INNER JOIN produto pr ON p.id_produto = pr.id;

SELECT p.id AS id_pedido, c.nome AS nome_cliente, pr.nome AS nome_produto,
       p.quantidade, p.valor_unitario, p.subtotal
FROM pedido p
INNER JOIN cliente c ON p.id_cliente = c.id
INNER JOIN produto pr ON p.id_produto = pr.id;

SELECT c.nome AS nome_cliente, pr.nome AS nome_produto, p.subtotal
FROM pedido p
INNER JOIN cliente c ON p.id_cliente = c.id
INNER JOIN produto pr ON p.id_produto = pr.id
ORDER BY p.subtotal DESC
LIMIT 5;

SELECT COUNT(*) AS quantidade_clientes
FROM cliente;

SELECT COUNT(*) AS quantidade_produtos
FROM produto;

SELECT c.nome AS nome_cliente, COUNT(p.id) AS quantidade_pedidos
FROM cliente c
LEFT JOIN pedido p ON c.id = p.id_cliente
GROUP BY c.id, c.nome
ORDER BY c.nome ASC;

SELECT pr.nome AS nome_produto, COUNT(p.id) AS quantidade_pedidos
FROM produto pr
LEFT JOIN pedido p ON pr.id = p.id_produto
GROUP BY pr.id, pr.nome
ORDER BY quantidade_pedidos DESC, pr.nome ASC;

SELECT SUM(subtotal) AS valor_total_pedidos
FROM pedido;

SELECT AVG(quantidade) AS media_quantidade_por_pedido
FROM pedido;

SELECT pr.nome AS nome_produto, COALESCE(SUM(p.subtotal), 0) AS total_vendido
FROM produto pr
LEFT JOIN pedido p ON pr.id = p.id_produto
GROUP BY pr.id, pr.nome
ORDER BY total_vendido DESC, pr.nome ASC;