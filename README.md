# Filed Under: city sectors

*Notes from the field. Charts from the wild.*

**Full post:** [filedunderpub.substack.com/p/city-sectors](https://filedunderpub.substack.com/p/city-sectors)

---

## The finding

Most sector employment shares held within a fold change of ±1 over the nine-year period from 2016 to 2024 — no sector more than doubled or fully collapsed relative to its 2016 baseline. Four of the ten cities saw a decline in Mining and gas extraction as their most-shifted sector; two cities saw the largest relative growth in agriculture.

San Antonio's Utilities sector more than doubled its employment share after a three-year decline. San Jose's Management of companies and enterprises sector surged sharply between 2023 and 2024.

---

## What's in this repo

| File | Contents |
|---|---|
| `data/qcew.csv` | BLS QCEW private-sector employment by 2-digit NAICS sector, 10 counties, 2016–2024 |
| `data-prep.R` | Script used to filter and export `data/qcew.csv` from the BLS source files |
| `analysis.Rmd` | Data loading, wrangling, fold-change calculation, statistical tests, and observations |
| `output/city_sectors.png` | The published chart |

The visual theme is proprietary and not included. Anyone running `analysis.Rmd`
can reproduce the data and statistical findings; the chart styling is not part of
this repository.

---

## Data source

U.S. Bureau of Labor Statistics. Quarterly Census of Employment and Wages (QCEW).
https://www.bls.gov/cew/
Accessed June 2026.

Annual files downloaded from the BLS QCEW data files:
`https://data.bls.gov/cew/data/files/{year}/csv/{year}_annual_by_area.zip`

Private-sector employment only (ownership code 5). County-level records for 10 major
U.S. counties, 2016–2024. Rows with zero or missing employment excluded.

Counties: San Diego CA (06073), Los Angeles CA (06037), Santa Clara CA (06085),
Cook IL (17031), New York NY (36061), Harris TX (48201), Maricopa AZ (04013),
Philadelphia PA (42101), Bexar TX (48029), Dallas TX (48113).

---

## Methodology notes

Industry sectors are 2-digit NAICS codes. Sector employment share is computed as the
sector's annual average employment divided by the county's total private-sector
employment (NAICS code 10) for that year.

Fold change is calculated relative to each sector's 2016 employment share:
`fold_change = (share_year / share_2016) − 1`. A value of 1.0 means the sector
doubled its share; −1.0 means it zeroed out.

The most-shifted industry per city is selected by the highest absolute mean fold
change across all nine years. Ties are broken by mean employment level over the
period (larger sector wins).

Statistical tests assess whether fold change from baseline differs across cities
for each 2-digit NAICS sector (2017–2024 only; 2016 is excluded as the reference
year). Normality was assessed per industry × city group (Shapiro-Wilk); variance
equality across cities was assessed per industry (Levene's test). Test selection
was adaptive: one-way ANOVA with Tukey HSD if assumptions held; Kruskal-Wallis
with Dunn's test otherwise. Multiple comparisons corrected with Benjamini-Hochberg.
Post-hoc results are condensed to the most significant industry per city.

Full code and annotated output are in `analysis.Rmd`.

---

*Filed Under. Observed in the wild.*
