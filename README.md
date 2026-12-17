# German Real Estate Market Analysis

**Portfolio Project 01 | Python • SQL • Statistics • Regression • BI**

> Important: `data/sample_real_estate_synthetic.csv` is entirely synthetic and is provided only to make the project runnable immediately. It is **not** official German housing-market data and must not be used to make claims about actual German property prices. Replace it with the official RWI-GEO-REDX Public Use File (PUF) for the final research version.

## Business question
How have regional housing-price indicators evolved across selected German cities, how do regions differ, and what statistical evidence can be used to describe those differences?

## Skills demonstrated
- Data loading, validation, cleaning and exploratory data analysis (Pandas, NumPy)
- Descriptive statistics, distributions, correlation and confidence intervals
- One-way ANOVA and hypothesis testing
- Simple and multiple linear regression with diagnostic checks
- SQL aggregation and regional comparison
- Visual storytelling and dashboard design for Power BI and Tableau

## Repository structure
```text
german-real-estate-market-analysis/
├── data/
│   └── sample_real_estate_synthetic.csv
├── notebooks/
│   └── 01_german_real_estate_analysis.ipynb
├── sql/
│   └── analysis_queries.sql
├── reports/
│   └── figures/
├── requirements.txt
├── .gitignore
└── README.md
```

## Quick start
1. Download or clone this repository.
2. Create and activate a virtual environment.
3. Install dependencies: `pip install -r requirements.txt`
4. Launch Jupyter: `jupyter lab`
5. Open `notebooks/01_german_real_estate_analysis.ipynb` and run all cells.

## Official data source for the research version
Use the **RWI-GEO-REDX Public Use File (PUF)** from the FDZ Ruhr at RWI. The V17 release covers January 2008–November 2025 and provides regional indices for apartments and houses (sales and rentals), including aggregated regional levels. The dataset is based on property listings from ImmobilienScout24 and uses quality-adjusted price indices.

- Dataset record: https://zenodo.org/records/22654875
- RWI dataset information and access: https://www.rwi-essen.de/en/research-advice/further/research-data-center-ruhr-fdz/data-sets/rwi-geo-red/x-real-estate-data-and-price-indices
- RWI-GEO-REDX code/documentation: https://github.com/Forschungsdatenzentrum-Ruhr/RWI-GEO-REDX

The PUF requires registration to access. Follow the dataset's documentation and choose an appropriate file (for example, apartment sales or house sales at municipality/district level). The official files are larger and use their own column names and structure. Inspect the selected file and map its fields to the standardized columns used in this project before running the full analysis. Do not assume that the synthetic sample's columns match the official workbook.

### Suggested standardized columns
For the analysis notebook, prepare a CSV with:
- `year` (integer)
- `region` (region/city/municipality label)
- `housing_type` (e.g., apartment sales, house sales, apartment rents)
- `price_index` (numeric index or documented index measure)
- `observations` (optional count, if supplied)

If you use an absolute price measure from the official file, name and interpret it accurately. Do not label an index as EUR per square metre. The optional `illustrative_price_eur_sqm` column exists only in the synthetic demo and is not used as an official-data field.

## Analysis plan
1. Validate schema, missing values, duplicates and numeric ranges.
2. Summarise annual and regional patterns.
3. Visualise index distributions and regional trends.
4. Calculate correlations (interpret cautiously; correlation is not causation).
5. Compare regional means using one-way ANOVA and report effect size/assumptions.
6. Estimate a simple time-trend model and a multiple regression with region controls.
7. Inspect residuals and model limitations.
8. Translate results into decision-oriented dashboard insights.

## SQL
The SQL script creates a normalized table for the standardized data and includes queries for annual trends, regional summaries, year-over-year change and regional rankings. It uses SQLite-compatible syntax.

## Dashboard deliverables
Build the same story in Power BI and Tableau:
- Overview: latest period, average index, annual change, number of regions
- Trend: annual index by region and housing type
- Regional comparison: ranking and distribution by region
- Statistical findings: confidence intervals, ANOVA result, model coefficients and limitations

## Responsible interpretation
- Listing-based price indices are not the same as completed transaction prices.
- Regional averages can hide within-region variation.
- A time trend or association does not establish causality.
- The synthetic demo is for code demonstration only; do not present its outputs as real-world findings.
- Respect RWI's data terms and do not attempt to re-identify individual homes or apartments.

## Suggested final portfolio additions
- Replace the synthetic CSV with a documented extract from the official PUF (subject to its terms).
- Save exported charts in `reports/figures/`.
- Add dashboard screenshots after building them in Power BI and Tableau.
- Update this README with real findings only after running the official dataset.
