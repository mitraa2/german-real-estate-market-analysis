# Dashboard Blueprint: German Real Estate Market

Use the standardized cleaned dataset exported from the notebook. Do not use the synthetic demonstration figures as real market findings.

## Page 1 — Market Overview
- KPI: latest-period index, annual percentage change, number of regions, selected housing type
- Line chart: index over time
- Slicers: housing type, region, year

## Page 2 — Regional Comparison
- Bar chart: latest index by region
- Box plot: distribution by region (if supported, otherwise use a distribution visual)
- Table: region, latest index, annual change

## Page 3 — Trends
- Multi-line time series by region
- Year-over-year change chart
- Highlight selected periods only when supported by the official data

## Page 4 — Statistical Findings
- Mean and 95% confidence interval
- ANOVA F-statistic, p-value and eta-squared
- Regression coefficient table with confidence intervals
- Plain-language notes on assumptions and limitations

## Design
- Use a restrained, accessible palette, clear units, descriptive titles and source footnotes.
- Label the metric accurately: an index is not automatically a price in EUR/m².
- Include source/version and data retrieval date.
