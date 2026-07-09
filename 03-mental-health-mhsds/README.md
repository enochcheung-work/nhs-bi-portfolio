# Project 3 — Mental Health Services (MHSDS) · Capstone

> Status: ⚪ starts 5 Oct 2026 (ships 15 Nov 2026)

## Problem

Demand for NHS mental health services is rising. Using the published MHSDS monthly statistics: how are referrals, people in contact with services, and waiting times moving — nationally and by provider/ICB — and where is pressure concentrated?

## Data

NHS England — Mental Health Services Monthly Statistics (published aggregate CSVs from the Mental Health Services Data Set). See [data/README.md](data/README.md).

## Method — full BI workflow

1. **Staging:** raw monthly CSVs loaded as-is into staging tables
2. **Cleaned views:** typed, filtered, measure-coded views on top of staging
3. **Analysis:** CTE + window-function queries against the views
4. **Dashboard:** multi-view Tableau dashboard with drill-down (national → ICB → provider)

SQL approach informed by NHS England's own published MHSDS reporting code ([nhsengland/MHSDS](https://github.com/nhsengland/MHSDS), MIT-licensed T-SQL) — idioms studied and translated to PostgreSQL, not copied.

## Findings

- _TBD_
- _TBD_
- _TBD_

## Dashboard

_Coming 15 Nov 2026._

## Skills demonstrated

Staging → view → analysis layering · reading & adapting production NHS SQL · CTEs + window functions in anger · multi-view Tableau dashboard with drill-down actions
