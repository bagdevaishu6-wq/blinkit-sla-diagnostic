# Requirements & KPI Definition

## Stakeholder grid

| Stakeholder | Interest | Influence | Quadrant | Action |
|---|---|---|---|---|
| Regional operations director | Cares a lot | Can change/approve/block | Manage Closely | Agree KPI and make weekly resource decisions. |
| Dark-store managers | Cares a lot | Cannot approve the overall work | Keep Informed | Share cluster/hour findings and operational context. |
| Rider-fleet lead | Cares a lot | Can change/approve/block | Manage Closely | Validate capacity and propose targeted rider moves. |
| Finance team | Cares less | Can change/approve/block | Keep Satisfied | Review cost before staffing changes. |
| Data/analytics team | Cares a lot | Can change/approve/block | Manage Closely | Maintain SQL logic, data quality and reconciliations. |
| Category team | Cares a lot | Cannot approve the overall work | Keep Informed | Review category-level patterns and handling processes. |
| Customer support lead | Cares less | Cannot approve the overall work | Monitor | Monitor complaint themes and escalate material changes. |

**Official-number owners:** Data/analytics owns the reproducible KPI calculation from the `orders` source table. The regional operations director owns the accepted operating target. Store operations and the rider-fleet lead should validate operational delivery-time records. The KPI in this diagnostic must match the defined `orders` table calculation.

## Questions and playback

1. **Replacement:** “What decision should this view help you make, and what comparison would make that decision clear?” The original asked for a chart type before understanding the decision.
2. **Replacement:** “How soon must a deteriorating cluster be identified, and how often can the team act?” The original assumed real-time was useful without testing the weekly decision cadence.
3. **Replacement:** “What level of detail helps you locate the problem and decide who should act?” The original presupposed a row-level late-order list.

**Playback:** You asked for a real-time dashboard of every late order. The actual need is to decide whether to add riders or staff, or hold back promotions, in specific dark-store clusters and hours. A weekly review is sufficient and daily action is not possible. I will build a weekly diagnostic segmented by city, cluster, hour band and category, highlighting the weakest cluster/hour cells. Compliance will use the inclusive 10-minute threshold and delivered orders only.

## Ask → Need → Build

| Ask | Need | Build |
|---|---|---|
| Real-time dashboard | Identify problem clusters in time for weekly action | Weekly cluster × hour-band view |
| Every late order | Locate recurring bottlenecks | Ranked cell compliance and focused delivery-time distributions |
| Add riders everywhere | Target resources where performance is weak | Lowest-N view and targeted recommendations |
| City-wide average | Understand segment differences | City, cluster, band and category breakdowns |

**Need statement:** The regional operations director needs to identify which dark-store clusters and hour bands require operational action each week so that staffing and promotion decisions improve on-time delivery to at least 80%.

## KPI definition

| Field | Definition |
|---|---|
| Name | Sub-10-Minute Compliance |
| Definition | Percentage of delivered orders completed in 10 minutes or less. |
| Question answered | What share of delivered orders met the 10-minute promise, overall and by segment? |
| Formula | `SUM(within_sla) * 100.0 / COUNT(delivery_minutes)` where `within_sla=1` for `delivery_minutes <= 10`; delivered orders only. Cancelled orders have NULL delivery time and are excluded. |
| Counted on | Delivered orders only |
| Date used | `order_date` |
| Cut by | City, cluster, hour band and product category |
| Target | At least 80% in every cluster and hour band |
| Deadline | End of the next quarter |
| Starting point | **79.01%** |
| Owner | Regional operations director |
| Source | `orders` table in `blinkit_sla.db` |

**Boundary note:** The fixed inclusive rule is `delivery_minutes <= 10`, so an order taking exactly 10 minutes counts as on time. Overall compliance is **79.01%**. With a strict `< 10` rule it would be **57.75%**. This difference is material and must be documented consistently. Cancelled orders are excluded from both denominators.

## Decision log

| Date | Decision | Roles agreeing | Why it matters |
|---|---|---|---|
| 2026-11-30 | Use delivered-only denominator and inclusive `<=10` rule. | Regional operations director, data analyst | Keeps SQL, spreadsheet and dashboard consistent. |
| 2026-11-30 | Use weekly cluster/hour diagnosis; no real-time alerting in this phase. | Regional operations director, rider-fleet lead, analyst | Matches the review cadence and action constraints. |

## Out of scope

- **Real-time alerts:** daily action is not possible; weekly review is sufficient.
- **Customer-level investigation:** this phase locates operational segments, not individual customer cases.
- **Causal attribution:** the data has no traffic, weather, rider availability, inventory or dispatch measures, so causes cannot be established.
