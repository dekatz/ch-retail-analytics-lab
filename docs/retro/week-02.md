# Retro: Lab-Woche 2

Datum: 30.12.2026 · Ergebnis: Mart `marts_favorita__sales_by_store_type` (Issue #4), README ergänzt (Issue #3)

## Was lief gut
- README-Block und Store-Typ-Mart an einem Abend durchgezogen, inklusive Review, Commit und Push vor 22:00.
- Bei jedem Fehler nachgehakt statt aufgegeben (z. B. `dbt test` vor `dbt build`, falscher Modellname in der Doku).

## Was hat gehakt
- Beim SQL-Modell wurden tote Spalten aus dem ersten Mart mitkopiert (`city`, `state`, `cluster`, `store_days`, `total_sales`, Datumsspalten).
- `is_low_sample` kam ins Modell, obwohl es in der Spec gestrichen war.
- Beides fiel erst im Review auf, weil unter Zeitdruck kopiert statt gegen die Spec gebaut wurde.

## Verbesserung fürs Repo
- Neuer Abschnitt in `CODING_STANDARDS.md`: Vor jedem Commit die geänderten Zeilen gegen Spec und Issue abgleichen, besonders bei kopierten Dateien.
