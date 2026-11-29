-- Pergunta: quais categorias mais faturam e quanto representam do total?
with por_categoria as (
    select
        coalesce(t.product_category_name_english, pr.product_category_name, 'sem_categoria') as categoria,
        count(distinct i.order_id)  as pedidos,
        sum(i.price)                as receita_produtos
    from pedidos_entregues p
    join order_items i using (order_id)
    join products pr using (product_id)
    left join category_translation t using (product_category_name)
    group by 1
)
select
    categoria,
    pedidos,
    round(receita_produtos, 2)                                                          as receita_produtos,
    round(100.0 * receita_produtos / sum(receita_produtos) over (), 2)                  as participacao_pct,
    round(100.0 * sum(receita_produtos) over (order by receita_produtos desc)
                / sum(receita_produtos) over (), 2)                                      as participacao_acumulada_pct
from por_categoria
order by receita_produtos desc
limit 15;
