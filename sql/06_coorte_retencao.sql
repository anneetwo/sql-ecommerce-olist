-- Pergunta: de cada turma (coorte) de novos clientes, quantos % voltam nos meses seguintes?
with primeira as (
    select customer_unique_id, min(date_trunc('month', order_purchase_timestamp))::date as coorte
    from pedidos_entregues
    group by 1
),
atividade as (
    select distinct
        p.customer_unique_id,
        f.coorte,
        date_diff('month', f.coorte, date_trunc('month', p.order_purchase_timestamp)::date) as meses_desde_inicio
    from pedidos_entregues p
    join primeira f using (customer_unique_id)
),
tamanho as (
    select coorte, count(*) as clientes from primeira group by 1
)
select
    a.coorte,
    t.clientes                                                                         as novos_clientes,
    round(100.0 * count(*) filter (where meses_desde_inicio = 1) / t.clientes, 2)      as mes_1_pct,
    round(100.0 * count(*) filter (where meses_desde_inicio = 2) / t.clientes, 2)      as mes_2_pct,
    round(100.0 * count(*) filter (where meses_desde_inicio = 3) / t.clientes, 2)      as mes_3_pct,
    round(100.0 * count(*) filter (where meses_desde_inicio between 1 and 6) / t.clientes, 2) as ate_6_meses_pct
from atividade a
join tamanho t using (coorte)
group by a.coorte, t.clientes
order by a.coorte;
