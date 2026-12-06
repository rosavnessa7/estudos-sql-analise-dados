-- =====================================================================
-- Arquivo:desafio_03_02_SQL
-- Banco de dados: vendas_lab2_db
-- Objetivo da tarefa: Listar cada cliente e a quantidade total de produtos
-- solicitados, ordenados pela maior quantidade total.
-- Colunas esperadas na saída: nome_cliente, quantidade_total
-- =====================================================================

use vendas_lab2_db;
select*from pedidos;
select*from clientes;

select clientes.nome_cliente, sum(pedidos.quantidade) as quantidade_total 
from pedidos
inner join clientes on pedidos.id_cliente = clientes.id_cliente
group by nome_cliente order by quantidade_total desc;
