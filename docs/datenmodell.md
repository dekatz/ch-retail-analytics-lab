# Datenmodell

## Übersicht

Schichtarchitektur: raw → staging → intermediate → marts.

## Quellen

| Quelle | Datenbank | Schema | Tabelle | Lader |
|--------|----------|--------|--------|--------|
| Favorita | lab | main | raw_train, raw_stores | `scripts/load_raw.py` |

## Staging

| Modell | Quelle | Granularität | Materialisierung |
|-------|--------|-------|-----------------|
| stg_favorita__train | favorita.raw_train | Zeile pro `id`, also pro Tag, Store und Family | view |
| stg_favorita__stores | favorita.raw_stores | Zeile pro `store_nbr` | view |

## Intermediate

geplant

## Marts

Beide Marts zeigen einen naiven Promo-Lift (Methoden-Demo). `marts_favorita__sales_by_store_type` fasst alle Families zusammen, deshalb ist der Lift durch den Family-Mix stark überhöht.

| Modell | Quelle | Granularität | Materialisierung |
|-------|--------|-------|-----------------|
| marts_favorita__sales | stg_favorita__train, stg_favorita__stores | Zeile pro `family` | table |
| marts_favorita__sales_by_store_type | stg_favorita__train, stg_favorita__stores | Zeile pro `store_type` | table |
