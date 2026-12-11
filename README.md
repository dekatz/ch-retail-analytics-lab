## Promo-Response und Preiselastizität als Proxy unter Preisdruck

### Kontext
Schweizer Konsumenten sind 2026/27 extrem preissensitiv. Detailhändler stehen unter Margendruck und müssen Sortimentsprofitabilität steuern. Echte Stückpreise sind in öffentlichen Transaktionsdaten selten verfügbar. Deshalb arbeiten wir mit messbaren Proxies und kombinieren zwei Quellen.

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

- [ ] Favorita-Modul `stg_promo_response`
- [ ] UCI-Modul `stg_price_elasticity`
- [ ] Gemeinsames Dashboard mit beiden Proxies
- [ ] Dokumentation der Annahmen und Transfer-Logik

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

**Hinweis**  
Die Daten dienen ausschliesslich der Methodenentwicklung und Demonstration. Bei Veröffentlichung oder Portfolio-Nutzung die jeweiligen Lizenzen und Zitationspflichten beachten.