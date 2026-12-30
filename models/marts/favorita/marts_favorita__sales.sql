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

-- Eine Zeile pro family × store × date, mit den zugehörigen store-metadaten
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

-- Durchschnittlicher Absatz pro family, aufgeteilt nach avg_sales_promo und avg_sales_regular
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

),

-- Lift und Markierung pro Family berechnen
with_lift as (

    select
        *,
        -- naiver Lift als Anteil, NULL ohne Promo-Tage (z. B. BOOKS)
        (avg_sales_promo - avg_sales_regular)
            / nullif(avg_sales_regular, 0)                          as promo_lift,
        -- true, wenn zu wenige Promo-Store-Tage für eine sichere Aussage
        promo_store_days < {{ var('min_promo_store_days') }}        as is_low_sample
    from promo_split

)

select
    family,
    promo_store_days,
    avg_sales_promo,
    avg_sales_regular,
    promo_lift,
    is_low_sample,
    -- Rang nach Lift, nur für sichere Families, sonst NULL
    case
        when not is_low_sample
            then dense_rank() over (
                partition by is_low_sample
                order by promo_lift desc
            )
    end                                                             as lift_rank

from with_lift