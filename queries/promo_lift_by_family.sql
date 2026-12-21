-- Absatz mit Aktion gegenüber ohne Aktion, pro Family
WITH family_avg AS(
    SELECT 
        family, 
        COUNT(CASE WHEN onpromotion > 0 THEN 1 END) AS n_promo,
        COUNT(DISTINCT (CASE WHEN onpromotion > 0 THEN store_nbr END)) AS n_stores_promo,
        AVG(CASE WHEN onpromotion > 0 THEN sales END) AS avg_sales_promo,
        AVG(CASE WHEN onpromotion = 0 THEN sales END) AS avg_sales_no_promo
    FROM read_csv('data/train.csv')
    GROUP BY family
)
SELECT
    family,
    avg_sales_promo,
    avg_sales_no_promo,
    n_promo,
    n_stores_promo,
    (avg_sales_promo - avg_sales_no_promo) / avg_sales_no_promo AS promo_lift
FROM family_avg
ORDER BY promo_lift DESC
;   