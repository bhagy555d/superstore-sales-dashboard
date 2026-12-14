# Superstore Sales & Profit Analysis

## Business Problem
The company wants to understand where it makes and loses money,
and whether discounting is hurting profitability.

## Dataset
Sample Superstore (Kaggle), 9,994 order lines, 2014-2017.

## Tools
PostgreSQL (SQL analysis), Power BI (dashboard, DAX), Power Query (cleaning)

## Key Findings

1. **Discounts above 20% destroy profit.** Lines with 0% discount earn +66.90
   profit on average and 1-20% earn +26.50, but 21-40% lose 77.86 and 40%+ lose
   106.71 per line. The 1,393 lines above 20% discount lose about 135K in total.
   **Recommendation:** cap discounts at 20% and require approval above that.

2. **Central is the weakest region.** It produces about 22% of sales but only
   about 14% of profit, with a 7.9% margin versus 14.9% in West. Its average
   discount is 24.0% versus 10.9% in West, and it has the largest gross
   losses (-56.3K).
   **Recommendation:** apply the discount cap in Central first.

3. **Tables, Bookcases and Supplies are loss-making.** Together they lose about
   22.4K despite 368K in sales. Tables alone account for about 79% of that.
   **Recommendation:** review Table pricing and discounts.

4. **Sales grew every year, but profit stayed low.** Revenue rose steadily from
   2014 to 2017 while profit remained comparatively flat.

## Dashboard
![Dashboard](dashboard.png)

## Files
- `analysis.sql`: all SQL queries
- `superstore.csv`: dataset
- `superstore_dashboard.pbix`: Power BI report
- `dashboard.png`: screenshot
