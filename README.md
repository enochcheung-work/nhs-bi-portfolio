# NHS Business Intelligence Portfolio

SQL (PostgreSQL) and Tableau projects built on open NHS England data, focused on the questions NHS BI teams actually answer: urgent care performance, prescribing costs, and mental health service demand.

**Stack:** PostgreSQL · Tableau Public · Git

| # | Project | Skills demonstrated | Dashboard |
|---|---------|--------------------|-----------|
| 1 | [A&E Attendances & 4-Hour Performance](01-ae-attendances/) | Joins, aggregation, date handling, first Tableau dashboard | _coming Aug 2026_ |
| 2 | [English Prescribing Costs](02-prescribing-costs/) | CTEs, window functions, indexing large tables (multi-million rows), Tableau parameters & actions | _coming Oct 2026_ |
| 3 | [Mental Health Services (MHSDS)](03-mental-health-mhsds/) | Full BI workflow: staging → views → analysis; SQL approach informed by [NHS England's published MHSDS code](https://github.com/nhsengland/MHSDS); multi-view drill-down dashboard | _coming Nov 2026_ |

Each project folder contains numbered SQL scripts (each headed by the question it answers), a data sourcing guide, dashboard screenshots, and a README covering problem → method → findings.

Built in public — progress log in [STUDY_PLAN.md](STUDY_PLAN.md).
