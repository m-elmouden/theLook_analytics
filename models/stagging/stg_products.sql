with source as (
    select * from {{ source('thelook_ecommerce', 'products') }}
),

renamed as (
    select
        id as product_id,
        cost,
        retail_price,
        name as product_name,
        brand,
        category,
        department
    from source
)

select * from renamed