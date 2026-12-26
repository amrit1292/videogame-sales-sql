# Video game sales analysis (MySQL)

**Question:** which platforms, genres and publishers drive the highest video game sales, globally and by region?

## Data
- Source: [Video Game Sales dataset on Kaggle](https://www.kaggle.com/datasets/gregorut/videogamesales), scraped from vgchartz.com.
- Sales figures are **millions of units sold**, not revenue.
- Rows analysed: 16,327 games. The source file has 16,598 rows; the difference appears to be the rows with no release year (`N/A`), which did not load into MySQL.
- Data collection ended in 2016, so totals for 2016 and 2017 are incomplete.

## Tools
MySQL (analysis), Excel (charts), PowerPoint (presentation).

## Methods
- Aggregation with `SUM`, `AVG`, `COUNT` and `ROUND`, grouped by platform, genre, publisher and year
- Filtering groups with `HAVING` (platforms with more than 100 million units)
- Ranking with the window function `RANK() OVER (PARTITION BY platform ORDER BY global_sales DESC)`
- Combining regional totals with `UNION ALL`

## Key findings
| Measure | Result |
|---|---|
| Total global sales | 8,820 million units |
| Average per game | 0.54 million units |
| Top platform | PS2: 1,233 million units |
| Top genre | Action: 1,723 million units |
| Peak year | 2008: 679 million units |

- PlayStation consoles account for the largest share of platform sales.
- Many of the best-selling individual games are Nintendo titles.
- Annual sales rose steadily from the mid-1990s, peaked in 2008 and declined afterwards (the post-2015 fall is partly due to incomplete data).

## Limitations
- Units sold, not revenue or profit.
- Rows with missing years were excluded at import.
- Sales estimates come from a third-party tracking site.

## Files
- `sqlprojectvg.sql`: all queries, with comments
- `vgsales2.csv`: global sales by year (query output)
- `Video_Game_Analysis.pptx`: presentation of findings
- [`Video_Game_Sales_Analysis_Report.pdf`](Video_Game_Sales_Analysis_Report.pdf): full project report (8 pages)
