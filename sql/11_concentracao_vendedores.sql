-- Pergunta: a receita depende de poucos vendedores? (Análise de Pareto)
with por_vendedor as (
    select i.seller_id, s.seller_state, sum(i.price) as receita
    from pedidos_entregues p
    join order_items i using (order_id)
    join sellers s using (seller_id)
    group by 1, 2
),
ranqueado as (
    select *,
        row_number() over (order by receita desc)                         as posicao,
        count(*) over ()                                                  as total_vendedores,
        sum(receita) over (order by receita desc) / sum(receita) over ()  as receita_acumulada
    from por_vendedor
)
select
    'Top ' || cast(round(100.0 * max(posicao) / max(total_vendedores)) as integer) || '% dos vendedores' as grupo,
    max(posicao)                                  as vendedores,
    round(100.0 * max(receita_acumulada), 1)      as pct_receita
from ranqueado
where receita_acumulada <= 0.8 or posicao = 1;
