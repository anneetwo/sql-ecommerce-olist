-- Pergunta: onde estão os clientes? Ticket médio e frete por estado.
with pedido as (
    select order_id, sum(price) as produtos, sum(freight_value) as frete
    from order_items
    group by order_id
)
select
    p.customer_state                                         as uf,
    count(*)                                                 as pedidos,
    round(sum(pe.produtos + pe.frete), 2)                    as receita,
    round(avg(pe.produtos + pe.frete), 2)                    as ticket_medio,
    round(100.0 * sum(pe.frete) / sum(pe.produtos + pe.frete), 1) as frete_pct_do_ticket
from pedidos_entregues p
join pedido pe using (order_id)
group by 1
order by receita desc;
