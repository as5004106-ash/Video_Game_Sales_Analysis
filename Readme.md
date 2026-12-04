Global Video Game Sales & Market Intelligence Analysis (1971–2024)
==================================================================

An end-to-end data analytics and business intelligence project exploring historical video game sales, console dominance, regional genre preferences, publisher efficiency, and critical reception across 17,385 releases and 12K+ unique titles using MySQL and Power BI.

---

Executive Summary & Key Insights
--------------------------------

- Global Market Volume: Total tracked sales reached 6.60K million (6.60 billion) units, averaging 0.38M units per release with an overall industry average Metacritic score of 7.26 / 10.
- Regional Market Dominance: North America accounts for over half of global revenue at 3.34B units (50.72%), followed by PAL/Europe at 1.91B units (29.03%), Other regions at 0.68B units (10.37%), and Japan at 0.65B units (9.87%).
- Console Era Leadership: Sony's PlayStation 2 (PS2) leads all hardware platforms in lifetime software volume, followed closely by the Xbox 360 (X360) and PlayStation 3 (PS3), with industry annual sales peaking sharply during the late-2000s console generation.
- Publisher Scale vs. Efficiency: Activision leads overall volume with 722.74M units (11.0% global share) across 1,014 releases, whereas Rockstar Games demonstrates unmatched per-title efficiency—generating 239.67M units across just 91 releases (2.63M units per release) alongside the highest average critic score (7.78).
- Cultural Genre Divergence: While Sports, Action, and Shooter titles derive more than half of their revenue from North America, Role-Playing Games (RPGs) exhibit a dramatically higher revenue share in Japan compared to any other genre.
- Multi-Platform Blockbusters: Aggregating across hardware platforms reveals Grand Theft Auto V as the single highest-grossing multi-platform title (>60M units), followed by multiple entries from the Call of Duty franchise and Minecraft.

---

Tech Stack & Architecture
-------------------------

- Database & SQL Engineering: MySQL Workbench (MySQL Server 8.0) — Exploratory data analysis, CTEs, window functions (ROW_NUMBER(), SUM() OVER()), conditional bucketing (CASE), and string aggregation (GROUP_CONCAT).
- Business Intelligence & Visualization: Microsoft Power BI Desktop — Relational modeling, custom DAX measures table (_Measures), dynamic slicers (genre, release_year, console), and multi-page interactive reporting.

---

SQL Analytical Pipeline
-----------------------

Eight structured SQL queries were developed to interrogate the dataset prior to BI modeling:

1. Global Blockbuster Ranking: Identified top-selling individual console releases worldwide.
2. Chronological Industry Growth: Aggregated annual sales and release volume using YEAR(release_date) to pinpoint peak industry years.
3. Console-Genre Specialization: Used CTEs and ROW_NUMBER() OVER(PARTITION BY console ...) to rank dominant genres per platform.
4. Regional Outliers: Filtered titles achieving massive commercial success in North America (na_sales > 5.0) while underperforming in Japan (jp_sales < 0.5), and vice versa.
5. Critic Score Tier Analysis: Bucketed Metacritic scores (Masterpiece 9.0+, Great 8.0–8.9, Good 7.0–7.9) to evaluate commercial correlation.
6. Publisher Market Share & Efficiency: Calculated publisher share of global revenue using window functions (SUM(SUM(total_sales)) OVER()) for publishers with >= 10 releases.
7. Multi-Platform Franchise Aggregation: Grouped by title with COUNT(DISTINCT console) and GROUP_CONCAT to measure combined cross-platform sales.
8. Regional Market Share by Genre: Computed regional percentage splits (NA %, JP %, PAL %) across all game genres.

---

Power BI Dashboard & DAX Measures
---------------------------------

Core DAX Measures (_Measures)

```dax
Total Global Sales (M) = SUM(vgsales[total_sales])
Total Releases = COUNTROWS(vgsales)
Unique Titles = DISTINCTCOUNT(vgsales[title])
Avg Sales per Release (M) = DIVIDE([Total Global Sales (M)], [Total Releases], 0)
Avg Critic Score = AVERAGE(vgsales[critic_score])
Global Market Share % = DIVIDE([Total Global Sales (M)], CALCULATE([Total Global Sales (M)], ALL(vgsales)), 0)

![alt text](image.png)

![alt text](image-1.png)