## Promo-Response und Preiselastizität als Proxy unter Preisdruck

### Kontext
Schweizer Konsumenten sind 2026/27 extrem preissensitiv. Detailhändler stehen unter Margendruck und müssen Sortimentsprofitabilität steuern. Echte Stückpreise sind in öffentlichen Transaktionsdaten selten verfügbar. Deshalb arbeiten wir mit messbaren Proxies und analysieren zwei Quellen getrennt.

### Problemformulierung
Welche Stores und Produktfamilien reagieren am stärksten auf Preisimpulse?  
Wir nutzen Promo-Response (Favorita) und echte Preiselastizität (UCI) als Proxies, um sensitive Einzugsgebiete und Sortimente zu identifizieren. Das Ergebnis ist ein Dashboard, das Priorisierungsentscheidungen für Bestand, Promotion und Sortiment unterstützt.

### Begriffe
| Begriff | Definition | Messung in diesem Projekt |
|---------|------------|---------------------------|
| Preiselastizität | Relative Änderung der nachgefragten Menge bei relativer Preisänderung | Direkt aus UCI (UnitPrice + Quantity) |
| Promo-Response | Absatzveränderung, wenn ein Artikel in Promotion ist | Sales an Promo-Tagen vs. Nicht-Promo-Tagen (Favorita, Store × Family) |
| Makro-Sensitivität | Absatzreaktion auf externe Preissignale | Reaktion auf Ölpreis-Veränderungen (Favorita, oil.csv) |

### Hybrid-Ansatz
Öffentliche Daten enthalten selten gleichzeitig Store-Level-Struktur und echte Stückpreise. Deshalb kombinieren wir:

- **Favorita** (Kaggle Store Sales – Time Series Forecasting): Store × Family × Tag, `onpromotion`-Flag, Ölpreis, Store-Metadaten.  
  → Stärkste Basis für Promo-Response, Makro-Sensitivität und Cluster-/Einzugsgebiets-Proxies.

- **UCI Online Retail**: Transaktionen mit UnitPrice, Quantity, InvoiceDate, CustomerID.  
  → Ermöglicht direkte Berechnung von Preiselastizität.

**Was das Projekt damit kann**
1. Promo-Response und Store-Cluster aus Favorita.
2. Echte Preiselastizität aus UCI.
3. Transfer der Methode auf OSM-Schweizer-Standorte und bestehende Einzugsgebietsmodelle.

**Grenzen**
- Favorita: keine Stückpreise, Ecuador-Kontext.
- UCI: kein Lebensmittelhandel, eher Geschenkartikel, Daten 2009–2011, Online.
- Beide sind Methoden-Artefakte, keine Schweizer Filialdaten.

### Transfer auf OSM-Schweizer-Standorte
Die ausländischen Daten dienen ausschliesslich der Methodenentwicklung. Übertragen wird die Analytik, nicht die Rohzahlen.

**Transfer-Schritte**
1. Mit Favorita/UCI die Pipeline validieren (dbt → Kennzahlen → Dashboard).
2. OSM-Supermarktstandorte als `dim_stores_ch` laden und um verfügbare Attribute ergänzen.
3. Output so bauen, dass Store-ID → Promo-Lift / Elastizität 1:1 auf Schweizer Store-IDs passt.
4. Sobald echte Schweizer Daten vorliegen: Modelle neu trainieren. Bis dahin klar als Methoden-Demo kennzeichnen.
5. Transparenz im Dashboard und in der Dokumentation:  
   „Methoden-Demo auf Basis Favorita/UCI, angewendet auf OSM-Schweizer-Standorte. Keine echten Schweizer Transaktionsdaten.“

**Was nicht übertragen wird**  
Absatzzahlen oder Preisniveaus aus Ecuador oder UK auf Schweizer Filialen. Nur die Berechnungslogik und die Store-Struktur.

### Pipeline und Status
dbt-Modelle für beide Quellen → aggregierte Kennzahlen (Promo-Lift, Elastizität) → Power BI Dashboard → später Mapping auf OSM-Standorte.

- [x] Rohdaten in DuckDB laden (`raw_train`, `raw_stores`)
- [x] Staging `stg_favorita__train` und `stg_favorita__stores` mit Tests
- [x] Mart `marts_favorita__sales` (naiver Promo-Lift)
- [x] Mart `marts_favorita__sales_by_store_type` (naiver Promo-Lift pro Store-Typ)
- [ ] BigQuery als Produktionsziel
- [ ] UCI-Elastizität, Power BI (Februar)
- [ ] Dokumentation der Annahmen und Transfer-Logik


### Warehouse-Diagramm
```mermaid
flowchart LR
    subgraph Rohdaten in DuckDB
        raw_train
        raw_stores
    end

    subgraph Staging Modell
        raw_train --> stg_favorita__train
        raw_stores --> stg_favorita__stores
    end

    subgraph Marts Modell
        stg_favorita__train --> marts_favorita__sales
        stg_favorita__train --> marts_favorita__sales_by_store_type
        stg_favorita__stores --> marts_favorita__sales_by_store_type
    end
```

### Methode

Der naive Promo-Lift wird als Anteil berechnet in den `marts_favorita__sales` Modell: (durchschnittlicher Absatz an Store-Tagen mit Promo − durchschnittlicher Absatz an Store-Tagen ohne Promo) geteilt durch den durchschnittlichen Absatz an Store-Tagen ohne Promo. Wenn `is_low_sample` wahr ist (`promo_store_days` < 100), wird der Lift weiterhin angezeigt, aber als unzuverlässig gekennzeichnet und aus der Rangliste ausgeschlossen. Hinweis «Methoden-Demo, keine echten Schweizer Transaktionsdaten».

Der Store-Typ-Mart nutzt dieselbe Formel, fasst aber alle Families zusammen, deshalb ist der Lift durch den Family-Mix überhöht.

### Datenquellen und Lizenzen

**Favorita / Store Sales – Time Series Forecasting**  
- Quelle: https://www.kaggle.com/competitions/store-sales-time-series-forecasting  
- Lizenz: Subject to Competition Rules (Kaggle-Account + Akzeptanz der Regeln erforderlich)  
- Zitation: Alexis Cook, DanB, inversion, and Ryan Holbrook. Store Sales - Time Series Forecasting. https://kaggle.com/competitions/store-sales-time-series-forecasting, 2021. Kaggle.

**UCI Online Retail / Online Retail II**  
- Quelle: https://archive.ics.uci.edu/dataset/352/online+retail (bzw. /502 für II)  
- Lizenz: CC BY 4.0  
- Zitation: Daqing Chen. Online Retail. UCI Machine Learning Repository. DOI: 10.24432/C5BW33 (bzw. 10.24432/C5CG6D).

**OSM-Supermarktstandorte Schweiz**  
- Quelle: OpenStreetMap  
- Lizenz: Open Database License (ODbL) 1.0 (Attribution erforderlich)

**Zusätzliche Datenquelle: Google Trends (Zeitverlauf, Unterregionen & Städte)**
- Quelle: Google Trends ([Explore-Ansicht](https://trends.google.com/trends/explore?date=2013-01-01%202017-08-15&geo=EC&q=trabajo,empleo,comprar))
- Suchbegriffe: `trabajo`, `empleo`, `comprar`
- Region: Ecuador (`EC`) – inkl. Aufschlüsselung nach **Unterregion (Subregion)** und **Stadt (City)**
- Kategorie: Alle Kategorien
- Zeitraum: 1. Januar 2013 – 15. August 2017
- Enthaltene CSV-Exporte: Interesse im Zeitverlauf, Unterregion (`geoMap.csv`), Stadt (`geoMap.csv` / Stadt-Export)
- Abgerufen am: `21.12.2026`
- Methodischer Hinweis: Die Werte in den CSV-Dateien (Zeitverlauf, Unterregionen und Städte) stellen ein relatives Suchinteresse auf einer Skala von `0` bis `100` für den Zeitraum `2013-01-01` bis `2017-08-15` in Ecuador dar – nicht die absoluten Suchanfragen. Werte wie `<1` weisen auf ein sehr geringes relatives Suchvolumen hin, und fehlende Werte in der Städte-Ansicht bedeuten, dass für diese Orte nicht genügend Daten vorlagen.
- Lizenz: keine offene Lizenz; Nutzung gemäss [Google-Nutzungsbedingungen](https://policies.google.com/terms), Quellenangabe «Google Trends» erforderlich.

**Hinweis**  
Die Daten dienen ausschliesslich der Methodenentwicklung und Demonstration. Bei Veröffentlichung oder Portfolio-Nutzung die jeweiligen Lizenzen und Zitationspflichten beachten.