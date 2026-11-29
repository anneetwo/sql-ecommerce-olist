-- Pergunta: em quais estados as entregas mais atrasam?
select
    customer_state                                                                     as uf,
    count(*)                                                                           as pedidos,
    round(avg(date_diff('day', order_purchase_timestamp, order_delivered_customer_date)), 1) as dias_medios_entrega,
    round(100.0 * avg(case when order_delivered_customer_date > order_estimated_delivery_date
                           then 1 else 0 end), 1)                                      as pct_atrasados
from pedidos_entregues
where order_delivered_customer_date is not null
group by 1
having count(*) >= 30          -- ignora estados com poucos pedidos
order by pct_atrasados desc
limit 10;
