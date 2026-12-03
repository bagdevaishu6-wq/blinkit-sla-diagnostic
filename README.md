# Blinkit Delivery SLA Diagnostic

This repository contains a reproducible, simulated four-week delivery SLA diagnostic.

## Contents
- `generate_data.py`, `blinkit_sla.db`, SQL scripts and CSV exports for Part B
- `docs/requirements.md` for Part A
- `blinkit_sla_analysis.xlsx` for Part C
- `docs/dashboard_spec.md`, `docs/one_page_report.md`, and `ai_log.md` for Part D

## Reproduce
Run `python3 generate_data.py` from the repository root. The script uses a fixed random seed. Run the SQL files against `blinkit_sla.db`. CSVs are fixed exports from that database.

All data is simulated for this learning exercise and does not describe actual Blinkit operations.
https://public.tableau.com/app/profile/vaishali.bagde/viz/blinkitSLAdiagnostic/Dashboard1?publish=yes

https://1drv.ms/i/c/941DF8B5AAAB98DD/IQAGwKetjnnySI3ndhDbk24LAR8A5UTzD80wNRRyCaLefQU?e=IKU0f1
