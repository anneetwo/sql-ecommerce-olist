-- Pergunta: quem são os melhores clientes? Segmentação RFM (Recência, Frequência, Valor).
with base as (
    select
        p.customer_unique_id,
        max(p.order_purchase_timestamp)::date as ultima_compra,
        count(distinct p.order_id)            as frequencia,
        sum(i.price + i.freight_value)        as valor
    from pedidos_entregues p
    join order_items i using (order_id)
    group by 1
),
referencia as (
    select max(ultima_compra) + 1 as hoje from base
),
notas as (
    select
        b.*,
        r.hoje - b.ultima_compra                         as recencia_dias,
        ntile(5) over (order by r.hoje - b.ultima_compra desc) as r,
        -- Quase todos compram 1 vez: frequência vira uma régua simples
        case when frequencia >= 3 then 5 when frequencia = 2 then 3 else 1 end as f,
        ntile(5) over (order by valor)                    as m
    from base b cross join referencia r
),
segmentos as (
    select *,
        case
            when r >= 4 and f >= 3 and m >= 4 then 'Campeões'
            when f >= 3                       then 'Fiéis'
            when r >= 4 and m >= 4            then 'Novos de alto valor'
            when r >= 4                       then 'Novos'
            when r <= 2 and m >= 4            then 'Alto valor em risco'
            when r <= 2                       then 'Hibernando'
            else 'Precisam de atenção'
        end as segmento
    from notas
)
select
    segmento,
    count(*)                                             as clientes,
    round(100.0 * count(*) / sum(count(*)) over (), 1)   as pct_clientes,
    round(avg(recencia_dias))                            as recencia_media_dias,
    round(avg(frequencia), 2)                            as frequencia_media,
    round(avg(valor), 2)                                 as valor_medio,
    round(100.0 * sum(valor) / sum(sum(valor)) over (), 1) as pct_receita
from segmentos
group by 1
order by sum(valor) desc;
