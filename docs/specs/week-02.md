# Spec: Lab-Woche 2 – Zweites Marts-Modell

## Ziel
Erstellung einer zweiten `marts_favorita__sales_by_store_type.sql` Modell, den naive Promo-Lift pro Store-Typ zeigt.

## Umfang
- Naiver Promo-Lift pro Store-Typ.
- Ein Mart, der aus `stg_favorita__train` und `stg_favorita__stores` baut, gruppiert nach `store_type`.

## Nicht-Umfang
- Kein bereinigter Lift: Der Lift pro Store-Typ spiegelt nicht den tatsächlichen Effekt wider. Er fasst alle Familien zusammen. Ein Store-Typ mit vielen Promo in starken Familien schneidet daher besser ab. 
- Oil, Transactions und Feiertage.
- Google Trends Ecuador `raw_ec_2013_2017`, später.

## Fertig-Kriterien
- [ ] `marts_favorita__sales_by_store_type.sql` in `marts/favorita`.
- [ ] `marts_favorita__sales_by_store_type` in `data/lab.duckdb` hat 5 Zeilen.
- [ ] `dbt build` grün, ohne Warnungen.
- [ ] `datenmodell.md` ist um das neue Modell ergänzt.
- [ ] Tests `unique` und `not_null` auf `store_type` in `marts_favorita__sales_by_store_type` sind grün.
- [ ] Naiver Lift pro Store-Type liegt als Query bzw. Modell vor (Pfad) und ist als Methoden-Demo gekennzeichnet.
- [ ] `git ls-files` zeigt keine `.csv`- und `.duckdb`-Dateien.

