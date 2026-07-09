# Session cards — Project 2: Prescribing (15 Aug – 12 Sep)

4 weeks. Retention-focused: spacing effect (CTEs resurface in weeks 3–4), interleaving (both concepts live simultaneously week 3+), elaboration (solve same question multiple ways), retrieval practice (solve cold, no reference).

**Resume hook (always current):** _starts 15 Aug — Week 1, Mon_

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

## Week 1 (15–21 Aug) — CTE foundation + data flow

**Learning goal:** Plain aggregation (Q1) → first CTE (Q2). Exposure to CTE syntax. Spacing begins.

- [ ] Mon–Tue: explore EPD portal; pull one month × one BNF chapter via API/download; adjust `01_create_tables.sql` columns; create table; load small pull
- [ ] Wed: sanity queries — row count, distinct drugs, total cost; commit notes to `02_load_clean.sql`
- [ ] Thu: Q1 (top 20 drugs) on small pull; commit `03_analysis_q1.sql`
- [ ] Fri: 20 min reading: CTE syntax (`WITH ... AS`); rewrite Q1 with a CTE for feel; commit both versions
- [ ] 🏋️ Sat: bulk-load **full** month of data; explore query performance; note timings
- [ ] 🏋️ Sun: Q2 (first real CTE: national total → join back); commit `03_analysis_q2.sql`; **card week 2**

## Week 2 (22–28 Aug) — CTE elaboration + window intro

**Learning goal:** CTE fluency (Q3 harder pipeline), retrieval check on Q1–Q2 cold, introduce window functions.

- [ ] Mon–Wed: Q3 (harder CTE pipeline: one drug class, cost per 1000 patients by ICB); load second month; commit `03_analysis_q3.sql`
- [ ] Thu: **Retrieval check** — solve Q1 and Q2 **from scratch, no reference materials open**; commit both cold solutions
- [ ] Fri: 20 min reading: window functions (`RANK`, `PARTITION BY`, `LAG`, `ORDER BY`); read about frames
- [ ] 🏋️ Sat: Q4 intro (RANK window function) on sample; commit `03_analysis_q4.sql`
- [ ] 🏋️ Sun: finalize Q4; **card week 3**

## Week 3 (29 Aug – 4 Sep) — interleaving + elaboration

**Learning goal:** CTEs + window functions live together. Elaboration: solve Q2 using window functions. Retrieval: Q3 cold.

- [ ] Mon–Tue: Q5 (LAG for month-over-month cost change); 10 min read on ORDER BY frames if needed; commit `03_analysis_q5.sql`
- [ ] Wed: **Elaboration session** — solve Q2 (national % of total) **using window functions instead of a CTE** (e.g., `SUM() OVER (ROWS BETWEEN UNBOUNDED PRECEDING...)`); commit as `03_analysis_q2_window_approach.sql`; compare both solutions
- [ ] Thu: add indexes; run EXPLAIN on Q3, Q4, Q5; measure timings before/after indexing; commit notes
- [ ] Fri: **Retrieval check** — solve Q3 **from scratch, no reference** (no looking at Q3 solution from last week, rebuild cold)
- [ ] 🏋️ Sat: Q6 (fastest-growing drugs, combines LAG + filtering); commit `03_analysis_q6.sql`
- [ ] 🏋️ Sun: Q7 (running cumulative spend, `SUM() OVER (ORDER BY month)`); **card week 4**

## Week 4 (5–12 Sep) — consolidation + Tableau + capstone prep

**Learning goal:** Both concepts maintain via retrieval + interleaving. Q8 synthesis. Dashboard build.

- [ ] Mon–Tue: Q8 (open-ended: ICBs deviating from national mix — likely combines CTEs for baseline + window functions for trends); commit `03_analysis_q8.sql`
- [ ] Wed–Thu: **Interleaving maintenance** — pick ONE question from Q1–Q3 (CTE-focused) and ONE from Q4–Q7 (window-focused); solve both **cold, no reference**; compare solutions side-by-side; commit both
- [ ] Fri: export top 3–4 queries to CSV for Tableau; test dashboard load; no new SQL
- [ ] 🏋️ Sat: build Tableau dashboard: parameters (drug picker, time range), calculated fields, chart layout (top drugs, ICB %, month-over-month, cumulative spend)
- [ ] 🏋️ Sun: **SHIP Sun 12 Sep.** Polish dashboard, publish to Tableau Public, take screenshot, update root README, **LinkedIn post #3**
