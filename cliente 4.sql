SELECT *
FROM pedido
INNER JOIN produto
ON pedido.id_produto = produto.id
ORDER BY pedido.id DESC
LIMIT 2;