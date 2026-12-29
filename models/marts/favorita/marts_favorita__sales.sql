with train as (

    select
        family,
        store_nbr,
        date,
        coalesce(sales, 0)        as sales,
        coalesce(onpromotion, 0)  as onpromotion
    from {{ ref('stg_favorita__train') }}

),

stores as (

    select
        store_nbr,
        city,
        state,
        store_type,
        cluster
    from {{ ref('stg_favorita__stores') }}

),

-- One row per family x store x date, with the store metadata attached
daily as (

    select
        train.family,
        train.store_nbr,
        train.date,
        train.sales,
        train.onpromotion,
        stores.city,
        stores.state,
        stores.store_type,
        stores.cluster,
        case when train.onpromotion > 0 then 1 else 0 end as is_promoted
    from train
    left join stores
        on train.store_nbr = stores.store_nbr

),

-- Average sales per family, split by promoted / non-promoted store-days
promo_split as (

    select
        family,
        count(*)                                                        as store_days,
        sum(is_promoted)                                                as promo_store_days,
        count(*) - sum(is_promoted)                                     as regular_store_days,
        avg(case when is_promoted = 1 then sales end)                   as avg_sales_promo,
        avg(case when is_promoted = 0 then sales end)                   as avg_sales_regular,
        sum(sales)                                                      as total_sales,
        min(date)                                                       as first_sale_date,
        max(date)                                                       as last_sale_date
    from daily
    group by family

)

select
    family,
    store_days,
    promo_store_days,
    regular_store_days,
    total_sales,
    first_sale_date,
    last_sale_date,
    avg_sales_promo,
    avg_sales_regular,

    -- Promotional Sales Lift
    (avg_sales_promo - avg_sales_regular)
        / nullif(avg_sales_regular, 0)          as promo_lift

from promo_split