# Weekly SLA Diagnostic: focus resources on the weakest cluster/hour cells

## Headline
Overall compliance is 79.01% against an 80% target; Whitefield - Lunch is 42.63% and Andheri - Evening is 48.49%.

## Audience and timeline
Regional operations director and rider-fleet lead; weekly review, with the target due by the end of the next quarter.

## Data source and period
Simulated `orders` table in `blinkit_sla.db`, 6,000 orders from 5 October to 1 November 2026. Delivered orders only; on time means 10 minutes or less.

## Decision required
The regional operations director must decide whether to target rider/staff capacity or hold back promotions in specific cluster/hour cells rather than adding riders everywhere.

## What we found
- Overall compliance is 79.01%, 0.99 percentage points below the 80% target.
- First 7 days: 80.97%; last 7 days: 76.14%, a 4.83-point decline.
- Whitefield - Lunch: 42.63% (251 delivered); Andheri - Evening: 48.49% (332); Koramangala - Evening: 59.54%.
- Thane - Morning is 93.40%, 13.40 points above the 80% target.
- Fruits & Vegetables is 62.40%, 17.60 points below the 80% target.

## Evidence
`cluster_band_cells.csv`, `daily_compliance.csv`, `category_compliance.csv`, `kpi_summary.csv`, `focus_delivery_minutes.csv`, `blinkit_sla_analysis.xlsx`.

## Recommendation
- **Start** a focused capacity review for Whitefield - Lunch and Andheri - Evening; compare rider availability and dispatch workload before reallocating staff.
- **Review** Koramangala - Evening separately; its 59.54% compliance is also below target.
- **Investigate** Fruits & Vegetables handling and picking workflow; its category compliance is 62.40%.
- **Avoid** blanket rider additions until cluster/hour evidence identifies where extra capacity is useful.

## Next steps
- Data analyst: validate the next weekly extract by 7 December 2026.
- Rider-fleet lead: propose targeted capacity options for the three bottleneck cells by 9 December 2026.
- Regional operations director: decide staffing/promotion actions by 11 December 2026.

## Limitations
Data is simulated and covers four weeks only. About 200 delivered orders per day means daily percentages are noisy; use weekly and cell-level patterns rather than overreacting to one day. Traffic, weather, rider supply, inventory, picking time and dispatch timestamps are absent, so cause unknown. Category-level differences may reflect order mix and cannot establish a causal effect.
