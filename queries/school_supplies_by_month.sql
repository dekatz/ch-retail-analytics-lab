/*
SCHOOL AND OFFICE SUPPLIES Absatz mit Aktion gegenüber ohne Aktion, pro Monat

Schau dir die Verteilung der 4'054 Promo-Zeilen an:

- **Zwei scharfe Spitzen:** März bis Mai (2'352 Zeilen, davon April 1'160 und Mai 962) und August bis September (1'565 Zeilen). Zusammen sind das **97 %** aller Aktionen.
- **Rest des Jahres fast leer:** Januar (3), Februar (8), November (7) und Dezember (2) haben praktisch keine Aktionen.
- **Warum zwei Spitzen?** Favorita kommt aus Ecuador, und dort gibt es zwei Schuljahres-Kalender: an der Küste startet die Schule im April/Mai, im Hochland im August/September. Deshalb siehst du pro Spitze auch nur etwa 31 bis 38 der 54 Filialen.

*/
WITH month_avg AS(
    SELECT 
        EXTRACT(MONTH FROM date) AS month, 
        COUNT(CASE WHEN onpromotion > 0 THEN 1 END) AS n_promo,
        COUNT(DISTINCT (CASE WHEN onpromotion > 0 THEN store_nbr END)) AS n_stores_promo,
        AVG(CASE WHEN onpromotion > 0 THEN sales END) AS avg_sales_promo,
        AVG(CASE WHEN onpromotion = 0 THEN sales END) AS avg_sales_no_promo
    FROM read_csv('data/train.csv')
    WHERE family = 'SCHOOL AND OFFICE SUPPLIES'
    GROUP BY month
)
SELECT
    month,
    avg_sales_promo,
    avg_sales_no_promo,
    n_promo,
    n_stores_promo,
    (avg_sales_promo - avg_sales_no_promo) / avg_sales_no_promo AS promo_lift
FROM month_avg
ORDER BY month
;
