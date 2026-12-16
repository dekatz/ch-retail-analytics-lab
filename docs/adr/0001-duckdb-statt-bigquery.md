# ADR 0001: DuckDB statt BigQuery

- Status: akzeptiert
- Datum: 16.12.2026

## Kontext
Eine lokale Datenbank ohne Cloud-Konto und ohne Zugangsdaten reicht.

## Entscheidung
DuckDB als lokale Datenbank in einer Datei für die Rohdaten und die dbt-Modelle.

## Erwogene Alternativen
- BigQuery braucht ein Cloud-Konto und Zugangsdaten.
- Snowflake mit einem Testkonto ginge auch, aber das ist ein neues Konto mit Ablaufdatum und lohnt sich nicht für zwei Tage.

## Folgen
Wir bauen die Modelle so, dass man später nur das Profil auf BigQuery umstellen muss. In `requirements.txt` kommen `duckdb` und `dbt-duckdb` dazu, und `*.duckdb` steht in der `.gitignore`