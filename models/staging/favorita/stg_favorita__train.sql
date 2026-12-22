SELECT
    id,
    date,
    store_nbr,
    family,
    sales,
    onpromotion
FROM {{ source('favorita', 'raw_train') }}