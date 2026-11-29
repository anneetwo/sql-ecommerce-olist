-- Pergunta: como os clientes pagam? Parcelamento aumenta o ticket?
select
    payment_type                                                          as forma_pagamento,
    count(distinct order_id)                                              as pedidos,
    round(100.0 * count(distinct order_id) / sum(count(distinct order_id)) over (), 1) as pct_pedidos,
    round(avg(payment_value), 2)                                          as valor_medio,
    round(avg(payment_installments) filter (where payment_type = 'credit_card'), 1) as parcelas_medias
from payments
where payment_type <> 'not_defined'
group by 1
order by pedidos desc;
