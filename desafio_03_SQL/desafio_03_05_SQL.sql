-- =====================================================================
-- Arquivo: desafio_03_05_SQL
-- Banco de dados: vendas_lab2_db
-- Objetivo da tarefa: Listar cada pedido com os três primeiros caracteres
-- do nome do cliente, o nome do produto e o valor total do pedido.
-- Colunas esperadas na saída:
--   id_pedido, nome_cliente_abreviado, nome_produto, total

use vendas_lab2_db;
select*from pedidos;
select*from clientes;
select*from produtos;

select
  p.id_pedido,
  substring(c.nome_cliente,1,3) as nome_cliente_abreviado,
  pr.nome_produto,
  p.total
from pedidos AS p
inner join clientes AS c on p.id_cliente = c.id_cliente
inner join produtos AS pr on p.id_produto = pr.id_produto;
