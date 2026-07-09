# Data sources — English Prescribing Dataset (EPD)

## Primary source

**NHSBSA Open Data Portal — English Prescribing Dataset (EPD) with SNOMED code**
https://opendata.nhsbsa.net/dataset/english-prescribing-dataset-epd-with-snomed-code

- Monthly CSV/ZIP downloads, published ~20th of each month with a two-month lag.
- ⚠️ Files are **huge** (GB-scale unzipped, millions of rows). Download over good wifi; don't open in Excel — load straight into Postgres with `\copy`.
- The portal also has a data API for filtered pulls if you only want one BNF chapter or ICB — a good way to start smaller.
- Note: the older dataset at `/dataset/english-prescribing-data-epd` is **retired**; use the SNOMED version above.

Key columns: BNF code/name (the drug), practice + ICB codes, items, quantity, actual cost, NIC.

## Local layout (gitignored except samples)

```
data/
├── raw/       # downloaded zips/CSVs
└── sample/    # first ~100 rows, committed
```

## Scope

Start with **one month, one BNF chapter** (e.g. chapter 4, CNS drugs) via the API to get the workflow right, then bulk-load full months.
