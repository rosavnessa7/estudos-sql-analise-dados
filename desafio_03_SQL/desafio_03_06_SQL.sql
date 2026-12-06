-- =====================================================================
-- Arquivo:desafio_03_06_SQL
-- Banco de dados: vendas_lab2_db
-- Objetivo da tarefa: Agrupar os pedidos pelo nome do produto, converter
-- os nomes dos produtos para minúsculas e mostrar a quantidade total pedida
-- para cada produto, ordenando pelo nome do produto.
-- Colunas esperadas na saída:
--   nome_produto_minusculo, quantidade_total_pedida

use vendas_lab2_db;
select*from pedidos;
select*from produtos;

select
lower(pr.nome_produto) as nome_produto_minusculo,
sum(p.quantidade) as quantidade_total_pedida
from pedidos as p
inner join produtos as pr on p.id_produto = pr.id_produto
group by pr.nome_produto;

