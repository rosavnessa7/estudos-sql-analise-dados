-- =====================================================================
-- Arquivo: :desafio_03_03_SQL
-- Banco de dados: vendas_lab2_db
-- Objetivo da tarefa: Exibir o nome de cada produto, seu total de vendas
-- e classificá-lo como "Receita Alta" se o total de vendas exceder R$ 300,
-- caso contrário, "Receita Baixa".
-- Colunas esperadas na saída: nome_produto, total_vendas, categoria_receita
-- =====================================================================

use vendas_lab2_db;
select*from pedidos;
select*from produtos;

select produtos.nome_produto, sum(pedidos.total) as total_vendas,
case 
	when sum(pedidos.total) > 300 then 'Receita alta'
    else 'Receita baixa'
    end as categoria_receita
from pedidos
inner join produtos on pedidos.id_produto = produtos.id_produto
group by nome_produto;
