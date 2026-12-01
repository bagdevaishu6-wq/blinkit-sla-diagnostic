# AI-Assisted Drafting and Validation Log

## Exact prompt

**Task:** Draft a concise one-page operational decision report from the verified figures below. Write prose only; do not calculate or change any number.

**Context:** The regional operations director needs a weekly diagnostic of simulated four-week delivery SLA performance. The agreed KPI counts delivered orders with `delivery_minutes <= 10`; cancelled orders are excluded.

**Constraints:** Use only the supplied figures. Do not invent causes. Use the phrase “cause unknown” where the data cannot explain a result. Name the comparison benchmark for every percentage-point comparison. Include at least three specific, verb-led actions. Mention that daily figures are noisy because there are about 200 delivered orders per day. Keep the report under 350 words.

**Format:** Headline; Audience and timeline; Data source and period; Decision required; What we found (maximum five bullets); Evidence; Recommendation; Next steps with owner and due date; Limitations.

**Verified figures supplied:** Overall 79.01%; target 80%; first seven days 80.97%; last seven days 76.14%; Whitefield - Lunch 42.63% (251 orders); Andheri - Evening 48.49% (332); Koramangala - Evening 59.54%; Thane - Morning 93.40%; Fruits & Vegetables 62.40%; strict `<10` overall 57.75%.

## First-draft issues and prompt changes

1. **Issue:** The first draft attributed the evening decline to traffic congestion, which is not present in the dataset. **Fix:** Added the explicit constraint “Do not infer or name operational causes; write ‘cause unknown’ when the source has no causal fields.”
2. **Issue:** The first draft called 79.01% “strong performance” without comparing it with the 80% target. **Fix:** Required every comparison to name its benchmark and state the percentage-point gap.
3. **Issue:** The first draft recommended hiring more riders across all stores, unsupported by the segment results. **Fix:** Required each recommendation to name a specific cluster/hour cell or category and to avoid blanket resource claims.

## Validation note

- **Title:** Weekly SLA Diagnostic — simulated Blinkit delivery SLA.
- **Sources:** `blinkit_sla.db` and the five Part B CSV exports.
- **AI usage:** Used AI for wording and report structure only; the figures were supplied as verified inputs.
- **Manual checks actually performed:** Queried overall and weekly compliance from SQLite; checked the three lowest ranked cells and category results against the CSV exports; checked the report word count and required headings.
- **Changes made:** Removed unsupported causal language, added explicit benchmarks, narrowed recommendations to named segments and included the daily-noise limitation.
- **Analysis limits:** Simulated data; four-week period; no traffic, weather, rider availability, inventory or dispatch-time fields. Results identify patterns, not causes.
