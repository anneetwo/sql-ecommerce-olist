-- Pergunta: a receita está crescendo? Qual a variação mês a mês?
with mensal as (
    select
        date_trunc('month', p.order_purchase_timestamp)::date as mes,
        count(distinct p.order_id)                            as pedidos,
        sum(i.price + i.freight_value)                        as receita
    from pedidos_entregues p
    join order_items i using (order_id)
    group by 1
)
select
    mes,
    pedidos,
    round(receita, 2)                                                       as receita,
    round(100.0 * (receita / lag(receita) over (order by mes) - 1), 1)      as variacao_pct_mes,
    round(sum(receita) over (order by mes), 2)                              as receita_acumulada
from mensal
order by mes;
