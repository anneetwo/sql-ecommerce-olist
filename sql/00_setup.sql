-- Cria views sobre os CSVs da Olist (baixados em data/).
-- DuckDB lê CSV direto, sem precisar importar.
create or replace view orders      as select * from read_csv_auto('data/olist_orders_dataset.csv');
create or replace view order_items as select * from read_csv_auto('data/olist_order_items_dataset.csv');
create or replace view customers   as select * from read_csv_auto('data/olist_customers_dataset.csv');
create or replace view payments    as select * from read_csv_auto('data/olist_order_payments_dataset.csv');
create or replace view reviews     as select * from read_csv_auto('data/olist_order_reviews_dataset.csv');
create or replace view products    as select * from read_csv_auto('data/olist_products_dataset.csv');
create or replace view sellers     as select * from read_csv_auto('data/olist_sellers_dataset.csv');
create or replace view category_translation as select * from read_csv_auto('data/product_category_name_translation.csv');

-- Pedidos válidos para análise de vendas: entregues (exclui cancelados, indisponíveis etc.)
create or replace view pedidos_entregues as
select
    o.order_id,
    o.customer_id,
    c.customer_unique_id,
    c.customer_state,
    o.order_purchase_timestamp,
    o.order_delivered_customer_date,
    o.order_estimated_delivery_date
from orders o
join customers c using (customer_id)
where o.order_status = 'delivered';
