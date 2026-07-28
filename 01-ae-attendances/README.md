# Project 1 — A&E Attendances & 4-Hour Performance

> Status: 🟡 in progress (ships 23 Aug 2026)

## Problem

NHS England sets a target that 95% of A&E patients are admitted, transferred or discharged within 4 hours. Which providers meet it, how has performance moved over time, and does attendance volume explain breaches?

## Data

NHS England A&E Attendances and Emergency Admissions monthly statistics — see [data/README.md](data/README.md) for sources and load instructions.

## Method

1. Load monthly provider-level data into PostgreSQL (`sql/01_create_tables.sql`, `sql/02_load_clean.sql`)
2. Analysis queries in `sql/03_analysis_*.sql` — each script is headed by the question it answers
3. Tableau Public dashboard built from query outputs

## Findings

<!-- Fill in when shipped: 3 bullet findings, each one sentence, each backed by a query -->
- _TBD_
- _TBD_
- _TBD_

## Dashboard

An operational A&E 4-hour performance dashboard modelled on a real NHS analytical product: a
**RAG-rated KPI header** (national performance vs the 4-hour standard, with month-on-month movement)
and **provider benchmarking** (quartile bands, league ranking, peer-median reference line), plus
supporting trend and department-type views. Requirements and acceptance criteria are specified in
**[tableau/DASHBOARD_SPEC.md](tableau/DASHBOARD_SPEC.md)**; it is fed by the extract queries
`queries/03_analysis_q9_kpi.sql` and `queries/03_analysis_q10_benchmark.sql`.

<!-- Tableau Public link + screenshot -->
_Coming 23 Aug 2026._

## Skills demonstrated

Joins · GROUP BY/HAVING · CASE · date handling · window functions (NTILE/RANK/PERCENTILE_CONT) · RAG performance classification · provider benchmarking · Excel→CSV→Postgres data wrangling · dashboard requirements spec · Tableau operational dashboard
