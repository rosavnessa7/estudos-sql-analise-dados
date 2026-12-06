-- =====================================================================
-- Arquivo: desafio_03_01_SQL
-- Banco de dados: vendas_lab2_db
-- Objetivo da tarefa: Obter todos os pedidos de produtos que custam mais
-- de R$ 25, exibindo id_pedido, id_produto, quantidade e total.
-- Colunas esperadas na saída: id_pedido, id_produto, quantidade, total
-- =====================================================================

use vendas_lab2_db;
select*from pedidos;
select*from produtos;

select pedidos.id_pedido, produtos.id_produto, quantidade, total from pedidos
inner join produtos on pedidos.id_produto = produtos.id_produto
where preco >= 25;

