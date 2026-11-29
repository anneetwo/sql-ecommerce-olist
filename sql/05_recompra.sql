-- Pergunta: os clientes voltam a comprar?
-- Usa customer_unique_id: na Olist, customer_id muda a cada pedido.
with compras_por_cliente as (
    select customer_unique_id, count(distinct order_id) as pedidos
    from pedidos_entregues
    group by 1
)
select
    case when pedidos = 1 then '1 pedido'
         when pedidos = 2 then '2 pedidos'
         else '3 ou mais' end                                   as faixa,
    count(*)                                                    as clientes,
    round(100.0 * count(*) / sum(count(*)) over (), 2)          as pct_clientes
from compras_por_cliente
group by 1
order by 1;
