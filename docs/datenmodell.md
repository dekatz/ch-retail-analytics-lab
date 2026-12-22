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
| stg_favorita__train | favorita.raw_train | Zeile pro `id`, also pro Tag, Filiale und Warengruppe | view |
| stg_favorita__stores | favorita.raw_stores | Zeile pro `store_nbr` | view |

## Intermediate

geplant

## Marts

geplant