# Coding Standards

1. **Python:** 
   - `ruff` läuft ohne Fehler oder Warnungen vor dem Commit.
   - Jede Funktion in `scripts/` hat Typannotationen für alle Parameter und den Rückgabewert.

2. **SQL und dbt:** 
   - `sqlfluff` läuft ohne Fehler, Schlüsselwörter gross.
   - Jedes Modell liegt in `models/staging/`, `models/intermediate/` oder `models/marts/`.
   - Namensregel für die Staging-Modelle ist `stg_<quelle>__<tabelle>`.
   - Tests stehen in einer YAML-Datei neben dem Modell
   - `pandas` nur ganz am Ende (z.B. Export/Ausgabe), nicht für Transformationen.

3. **Sprache:** 
   - Variabelennamen im Code, Dateien, Modelle und Spalten auf Englisch.
   - Kommentare, Docstrings und Commit-Nachrichten auf Deutsch.

4. **Git:** 
   - Commit-Nachrichten in Befehlsform.
   - Nur ein Thema pro Commit
   - Kein `git add .`, Dateien einzeln stagen.

5. **Projektregeln:**
   - Nicht ins Repo gehören `data/`, `*.csv`, `*.duckdb`, `.env`, `profiles.yml`, Schlüssel (`*.json`, z. B. BigQuery-Service-Account) und PDFs, und das ist über `.gitignore` abgesichert.
   - Jede Datenquelle steht im README unter Datenquellen mit Name, Link und Lizenz.
   - Jede Abfrage und jedes Modell mit Ergebnissen trägt den Hinweis ‹Methoden-Demo, keine echten Schweizer Transaktionsdaten›.
   - Keine Namen von Arbeitgebern, für die ich nicht gearbeitet habe.

6. **Fertig-Kriterium:** Fertig, wenn jeder Abschnitt prüfbare Regeln hat und Mentor die Datei vor dem Commit geprüft hat.

7. **Vor jedem Commit**
   - `git diff` lesen und jede geänderte Zeile gegen Spec und Issue prüfen: nicht mehr, nicht weniger.
   - Bei kopierten Dateien: jede übernommene Spalte, jeden CTE und jeden Kommentar einzeln begründen; was die Spec nicht verlangt, fliegt raus.
