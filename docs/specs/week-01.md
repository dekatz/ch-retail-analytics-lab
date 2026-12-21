# Spec: Lab-Woche 1 – Favorita in DuckDB und erstes dbt-Staging

## Ziel
Lege das Fundament (DuckDB, dbt-Staging mit Tests), um den **naiven Promo-Lift** pro Family zu berechnen.

## Umfang
- Naiver Promo-Lift pro Family.
- Favorita-Rohdaten in DuckDB, Datenmodell-Entwurf, dbt-Projekt + erstes Staging-Modell + Tests

## Nicht-Umfang
- Elastizität bzw. den bereinigten Lift. Preisdaten sind nicht vorhanden in Favorita. Elastizität ab Woche 2 mit UCI.
- Oil, Transactions und Feiertage.
- Google Trends Ecuador `raw_ec_2013_2017`, später.

## Fertig-Kriterien
- [ ] `raw_train` in `data/lab.duckdb` hat 3'000'888 Zeilen.
- [ ] `raw_stores` in `data/lab.duckdb` hat 54 Zeilen.
- [ ] `dbt build` läuft ohne Fehler.
- [ ] `docs/datenmodell.md` beschreibt Tabellen, Schlüssel und Beziehungen.
- [ ] Tests `unique` und `not_null` auf `id` in `stg_favorita__train` sind grün.
- [ ] Naiver Lift pro Family liegt als Query bzw. Modell vor (Pfad) und ist als Methoden-Demo gekennzeichnet.
- [ ] `git ls-files` zeigt keine `.csv`- und `.duckdb`-Dateien.

