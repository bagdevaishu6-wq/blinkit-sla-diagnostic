# Dashboard Specification

All figures come from the Part B CSV exports. KPI rule: delivered orders only, `delivery_minutes <= 10`.

## W1 — Daily Trend
- **Source:** `daily_compliance.csv`
- **Columns:** `order_date` (continuous date). **Rows:** `compliance_pct`.
- **Marks:** Line; neutral colour; point markers; tooltip includes date, delivered orders and compliance; no point labels.
- **Filter/sort:** No filter; date ascending.
- **Point annotation:** “Lowest observed day: 72.86% on 2026-10-31; daily figures are noisy.”
- **Area annotation:** “Last seven days (26 Oct–1 Nov): 76.14% versus 80.97% in the first seven days.”
- **Values:** First day 5 Oct = 76.50%; last day 1 Nov = 73.91%; lowest day 2026-10-31 = 72.86%.

## W2 — Cluster-Band Cells
- **Source:** `cluster_band_cells.csv`
- **Columns:** `compliance_pct`. **Rows:** `cell_label`.
- **Marks:** Bar; three lowest cells highlighted, all remaining cells grey; labels shown to two decimals.
- **Filter/sort:** Sort ascending by compliance; dashboard `city` filter applies to W2 only.
- **Annotation:** “Priority bottleneck — below 60%.”
- **Highlighted values:** Whitefield - Lunch 42.63%; Andheri - Evening 48.49%; Koramangala - Evening 59.54%.

## W3 — Worst N
- **Source:** `cluster_band_cells.csv`
- **Parameter:** `p_Worst_N`, integer, current value 3, allowed range 3–7, step 1.
- **Columns:** `compliance_pct`. **Rows:** `cell_label`.
- **Marks:** Bar; highlight colour; labels on.
- **Filter/sort:** Bottom N filter on `compliance_pct`, N controlled by `p_Worst_N`; ascending sort. Exclude W3 from city filter.
- **N=3:** Whitefield - Lunch 42.63%; Andheri - Evening 48.49%; Koramangala - Evening 59.54%.
- **N=5:** Above three plus Powai - Evening 74.26% and Powai - Lunch 77.87%.
- **Click action:** Dashboard Filter Action from W2 to W3, run on Select; clearing selection shows all. Selecting Whitefield - Lunch filters W3 to Whitefield - Lunch only (42.63%).

## W4 — Category
- **Source:** `category_compliance.csv`
- **Columns:** `compliance_pct`. **Rows:** `category`.
- **Marks:** Bar; Fruits & Vegetables highlighted, other four grey; labels on.
- **Filter/sort:** Ascending compliance; no city filter.
- **Annotation:** “Fruits & Vegetables is 62.40%, below the 80% target.”
- **Values:**
- Fruits & Vegetables: 62.40%
- Household: 81.63%
- Snacks & Beverages: 83.56%
- Personal Care: 84.57%
- Dairy & Bread: 84.74%

## W5 — Big Numbers
- **Source:** `kpi_summary.csv`
- **Columns:** None. **Rows:** None.
- **Marks:** Enlarged text marks; separate KPI text views; neutral colour.
- **Filter/sort:** None.
- **Values:** Overall 79.01%; first 7 days 80.97%; last 7 days 76.14%.

## Dashboard assembly and interactivity
- **Size:** 1200 × 768 pixels.
- **Title:** “10-Minute Delivery SLA — Weekly Bottleneck Review | 5 Oct–1 Nov 2026”.
- **Layout order:** W5 across the top; W1 below it; W2 and W3 side by side; W4 full-width at the bottom.
- **City filter:** Show `city` on dashboard and apply to W2 only. It cannot reach W1 (no city field), W3 (deliberately excluded to preserve overall lowest-N selection), W4 (category CSV has no city), or W5 (summary CSV has no city). W3 must not be city-filtered, otherwise it would rank a city subset rather than the overall N lowest cells.
- **Click-to-filter:** W2-to-W3 Filter Action, source W2, target W3, run on Select; clearing selection restores all. Clicking Whitefield - Lunch makes W3 show that single cell at 42.63%.

## Five-point story
1. “Overall compliance is 79.01%, below the 80% target.” Show W5; annotation: “Target is at least 80%.”
2. “Last-seven-day compliance is 76.14%, versus 80.97% in the first seven days.” Show W1; annotate 26 Oct–1 Nov area.
3. “Whitefield - Lunch is the weakest cell at 42.63%.” Show W2; annotate “Priority bottleneck — below 60%.”
4. “Andheri - Evening is at 48.49%, less than half of delivered orders on time.” Show W3; annotate “Second-lowest cell.”
5. “Fruits & Vegetables compliance is 62.40%, below 80%.” Show W4; annotate “Category pattern; cause unknown.”
