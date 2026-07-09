# Session cards — Project 2: Prescribing (24 Aug – 4 Oct)

Week 1 pre-carded; card weeks 2–6 each Sunday (15 min). Analysis questions below drive the SQL learning: Q1–3 need CTEs, Q4–7 need window functions.

**Resume hook (always current):** _starts 24 Aug — card 1_

## Analysis questions

1. Top 20 drugs by total cost last month (warm-up: plain aggregation)
2. Cost per ICB, as % of national total (first CTE: national total → join back)
3. For one drug class, cost per 1,000 patients by ICB — fair comparison needs a CTE pipeline
4. Top 10 drugs **per ICB** — `RANK() OVER (PARTITION BY icb)`
5. Month-over-month cost change per drug — `LAG()`
6. Fastest-growing drugs over the loaded window (combine 5 with filtering)
7. Running cumulative spend through the year — `SUM() OVER (ORDER BY month)`
8. Which ICBs deviate most from national prescribing mix? (open-ended, capstone-prep)

🎨 **Curiosity slot:** e.g. "how much does the NHS spend on my own prescription?"

## Week 1 (24–30 Aug) — get data flowing
- [ ] Mon: explore the EPD portal; pull one month × one BNF chapter via API/filtered download
- [ ] Tue: adjust `01_create_tables.sql` to the real header; create table; load the small pull
- [ ] Wed: sanity queries — row count, distinct drugs, total cost; note oddities in 02_load_clean.sql
- [ ] Thu: Q1 (top 20 drugs) on the small pull
- [ ] Fri: 20 min reading: CTE syntax (`WITH ... AS`); rewrite Q1 with a CTE just to feel it
- [ ] 🏋️ Sat: bulk-load one **full** month; feel the slowness; note query timings
- [ ] 🏋️ Sun: Q2 (ICB % of national — first real CTE); card week 2

## Weeks 2–6 — card on Sundays
- Week 2: Q3 + second month loaded; CTE fluency
- Week 3: Q4–Q5; 20-min reads: RANK/PARTITION BY, then LAG; add indexes, measure before/after
- Week 4: Q6–Q7; start Tableau charts from query extracts
- Week 5: dashboard build — parameters (drug picker), actions
- Week 6 (28 Sep – 4 Oct): catch-up/polish only. **SHIP Sun 4 Oct.** LinkedIn post #3.
