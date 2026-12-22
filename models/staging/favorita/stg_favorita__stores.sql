SELECT
    store_nbr,
    city,
    state,
    type AS store_type,
    cluster
FROM {{ source('favorita', 'raw_stores') }}