with orders as (
    select * from {{ ref('stg_order_items') }}
),

products as (
    select * from {{ ref('stg_products') }}
),

final as (
    select
        orders.order_item_id,
        orders.order_id,
        orders.user_id,
        orders.product_id,
        orders.status,
        orders.created_at,
        orders.sale_price,
        products.cost as product_cost,
        -- Calcul de la marge (Mesure importante pour le BI)
        orders.sale_price - products.cost as profit_margin
    from orders
    left join products on orders.product_id = products.product_id
)

select * from final