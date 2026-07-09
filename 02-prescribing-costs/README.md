# Project 2 — English Prescribing Costs

> Status: ⚪ starts 24 Aug 2026 (ships 4 Oct 2026)

## Problem

GP prescribing costs the NHS billions per year. Where does the money go — which drugs, which regions (ICBs), and what's trending up? Can we spot the fastest-growing cost lines early?

## Data

NHSBSA English Prescribing Dataset (EPD with SNOMED code) — monthly files, **millions of rows each**. See [data/README.md](data/README.md).

## Method

1. Load 3–6 months into PostgreSQL; add indexes once queries get slow (that pain is a feature of this project)
2. Analysis with **CTEs and window functions** (`RANK`, `LAG`, running totals) in `sql/03_analysis_*.sql`
3. Tableau dashboard with parameters (pick a drug/ICB) and dashboard actions

## Findings

- _TBD_
- _TBD_
- _TBD_

## Dashboard

_Coming 4 Oct 2026._

## Skills demonstrated

CTEs · window functions (RANK, LAG, SUM OVER) · indexing & query performance on multi-million-row tables · Tableau parameters, calculated fields, actions
