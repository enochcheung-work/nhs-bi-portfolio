# Data sources — MHSDS Monthly Statistics

## Primary source

**NHS England — Mental Health Services Monthly Statistics**
https://digital.nhs.uk/data-and-information/publications/statistical/mental-health-services-monthly-statistics

- Open in a browser (the site blocks scripted fetches). Each monthly publication page links CSV data files.
- The main data file is **long format**: one row per (reporting period, breakdown, org, measure ID, value). Very different from projects 1–2 — pivoting long→wide via views is a core skill here.
- The measure metadata file on each publication page decodes measure IDs (e.g. MHS01 = people in contact with services).

## Reference code

**nhsengland/MHSDS** — https://github.com/nhsengland/MHSDS
NHS England's production T-SQL for MHSDS dashboards (MIT license). Use for idioms and measure logic; translate to Postgres, credit in README, never paste.

## Local layout (gitignored except samples)

```
data/
├── raw/       # monthly CSVs + metadata files
└── sample/    # first ~100 rows, committed
```

## Scope

Start with the latest single month, national-level measures only. Add org-level breakdowns and back-months once views work.
