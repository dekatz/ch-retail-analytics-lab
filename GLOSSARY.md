# Glossar

- **Store** — Eine einzelne Filiale im Favorita-Datensatz (`store_nbr`, insgesamt 54 Filialen). Stammdaten wie Stadt, Region, Typ und Cluster liegen in `stores.csv`

- **Family** — 33 Produktgruppen. Es gibt keine Einzelartikel/SKUs.

- **Aktion / Promo-Tag** — Aktion ist wenn `onpromotion > 0`, wobei `onpromotion` ist die **Anzahl Artikel** dieser Family, die an diesem Tag in dieser Filiale in Aktion waren (von 0 bis 741).

- **Naiver Promo-Lift** — Der einfache Durchschnitt über alle Zeilen vermischt die Rabattwirkung mit Saisonalität, Filial-Auswahl und kleinen Stichproben — er beweist also noch keinen kausalen Effekt. Promo-Lift = (Durchschnitt mit Aktion − Durchschnitt ohne Aktion) / Durchschnitt ohne Aktion x 100

​
 
