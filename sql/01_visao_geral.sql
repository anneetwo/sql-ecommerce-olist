-- Pergunta: qual o tamanho do negócio? Pedidos, clientes, receita e ticket médio.
with receita_pedido as (
    select order_id, sum(price + freight_value) as valor
    from order_items
    group by order_id
)
select
    count(distinct p.order_id)                       as pedidos,
    count(distinct p.customer_unique_id)             as clientes_unicos,
    round(sum(r.valor), 2)                           as receita_total,
    round(avg(r.valor), 2)                           as ticket_medio,
    min(p.order_purchase_timestamp)::date            as primeira_compra,
    max(p.order_purchase_timestamp)::date            as ultima_compra
from pedidos_entregues p
join receita_pedido r using (order_id);
