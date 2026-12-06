-- =====================================================================
-- Arquivo:desafio_03_04_SQL
-- Banco de dados: vendas_lab2_db
-- Objetivo da tarefa: Encontrar clientes que fizeram pelo menos dois pedidos
-- em dezembro de 2023, com cada pedido totalizando mais de R$ 100.
-- Exibir seus nomes e o número de pedidos qualificados.
-- Colunas esperadas na saída: nome_cliente, total_pedidos

use vendas_lab2_db;
select*from pedidos;
select*from clientes;

select clientes.nome_cliente, count(pedidos.id_pedido) as total_pedidos
from pedidos 
inner join clientes on pedidos.id_cliente = clientes.id_cliente
where  data_pedido between '2023-12-01' and '2023-12-31' and pedidos.total > 100
group by clientes.nome_cliente
having count(pedidos.id_pedido) >= 2; 
