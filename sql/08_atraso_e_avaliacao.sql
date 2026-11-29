-- Pergunta: atraso na entrega derruba a nota que o cliente dá?
with entregas as (
    select
        order_id,
        date_diff('day', order_purchase_timestamp, order_delivered_customer_date) as dias_entrega,
        order_delivered_customer_date > order_estimated_delivery_date            as atrasou
    from pedidos_entregues
    where order_delivered_customer_date is not null
),
nota as (
    select order_id, avg(review_score) as nota from reviews group by 1
)
select
    case when e.atrasou then 'Com atraso' else 'No prazo' end         as situacao,
    count(*)                                                          as pedidos,
    round(avg(e.dias_entrega), 1)                                     as dias_medios_entrega,
    round(avg(n.nota), 2)                                             as nota_media,
    round(100.0 * avg(case when n.nota <= 2 then 1 else 0 end), 1)    as pct_notas_1_ou_2
from entregas e
left join nota n using (order_id)
group by 1
order by 1;
