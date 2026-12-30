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
        store_type
    from {{ ref('stg_favorita__stores') }}

),

-- Eine Zeile pro family × store × date, mit den zugehörigen store-metadaten
daily as (

    select
        train.family,
        train.store_nbr,
        train.date,
        train.sales,
        train.onpromotion,
        stores.store_type,
        case when train.onpromotion > 0 then 1 else 0 end as is_promoted
    from train
    left join stores
        on train.store_nbr = stores.store_nbr

),

-- Durchschnittlicher Absatz pro Store-Family-Tag, aufgeteilt nach avg_sales_promo und avg_sales_regular
promo_split as (

    select
        store_type,
        sum(is_promoted)                                                as promo_store_days,
        avg(case when is_promoted = 1 then sales end)                   as avg_sales_promo,
        avg(case when is_promoted = 0 then sales end)                   as avg_sales_regular

    from daily
    group by store_type

),

-- Lift und Markierung pro Store-Family-Tag berechnen
with_lift as (

    select
        *,
        -- naiver Lift als Anteil, NULL ohne Promo-Tage (z. B. BOOKS)
        (avg_sales_promo - avg_sales_regular)
            / nullif(avg_sales_regular, 0)                          as promo_lift
    from promo_split

)

select
    store_type,
    promo_store_days,
    avg_sales_promo,
    avg_sales_regular,
    promo_lift

from with_lift