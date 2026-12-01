SELECT *
FROM cliente
INNER JOIN pedido
ON cliente.id = pedido.id_cliente;