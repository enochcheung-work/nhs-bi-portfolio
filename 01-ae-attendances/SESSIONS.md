# Session cards — Project 1: A&E (10 Jul – 14 Aug)

One card per session. Do the card, commit, tick it, write the resume hook. Weekend blocks marked 🏋️ (high-friction work).

**Resume hook (always current):** _start here → Week 2, card Fri (tidy scripts)_

## The 8 analysis questions (each becomes a `03_analysis_*.sql` script)

1. Which 10 providers had the most attendances last month?
2. What is each provider's 4-hour breach **rate** (breaches ÷ attendances)? Who's worst?
3. National monthly attendance trend over 12 months — is demand growing?
4. National 4-hour performance trend — moving toward or away from 95%?
5. Do type-1 (major) departments perform worse than type-3 (minor)? (CASE + aggregation)
6. Is there a winter effect? Compare Dec–Feb vs Jun–Aug averages.
7. Do high-volume providers breach more? (bucket providers by attendance volume with CASE, compare breach rates)
8. Which providers improved/worsened most year-on-year? (self-join on period)

**Plus two dashboard-support extracts** (window functions, feed the Tableau build):

9. RAG KPI header extract — national headline KPIs for the latest month, RAG-rated vs the 4-hour standard, + per-provider RAG. (`03_analysis_q9_kpi.sql`)
10. Provider benchmarking extract — rank + quartile band + peer median. (`03_analysis_q10_benchmark.sql`)

🎨 **Curiosity slot:** any question of your own against this data — counts as a full session.

## Week 1 (10–16 Jul) — load one month
- [x] Mon: download latest monthly file, convert to CSV, save to `data/` per data/README layout
- [x] Tue: adjust `01_create_tables.sql` columns to match real file; create table
- [x] Wed: `\copy` the CSV in; fix load errors (there will be some — that's the lesson)
- [x] Thu: write `02_load_clean.sql`: check row count, NULLs, duplicate org codes
- [x] Fri: answer Q1 (top 10 providers) — first `03_analysis_q1.sql`
- [x] 🏋️ Sat (3h): answer Q2 (breach rate); 20 min reading: aggregate functions + HAVING
- [x] 🏋️ Sun (3h): load 11 more months (loop the download/convert/copy routine); card week 2

## Week 2 (17–23 Jul) — trends
- [x] Mon: Q3 (attendance trend) — GROUP BY period
- [x] Tue: Q4 (performance trend vs 95%)
- [x] Wed: Q5 (type-1 vs type-3, CASE)
- [x] Thu: Q6 (winter effect)
- [ ] Fri: tidy scripts: header comments, consistent formatting
- [x] 🏋️ Sat: Q7 (volume buckets); 20 min reading: CASE in aggregations
- [ ] 🏋️ Sun: Q8 (year-on-year self-join — hardest query, fresh weekend brain); card week 3

## Week 3 (24–30 Jul) — extracts + core professional views
Build to the spec: **[tableau/DASHBOARD_SPEC.md](tableau/DASHBOARD_SPEC.md)**. This is not "make 4 charts" — it's an operational NHS performance dashboard with a RAG KPI header and provider benchmarking. Read the spec first; the acceptance checklist is the definition of done.
- [ ] Mon: write & run `03_analysis_q9_kpi.sql` (RAG KPI extract); paste result block, sanity-check national performance %
- [ ] Tue: write & run `03_analysis_q10_benchmark.sql` (rank, NTILE quartiles, PERCENTILE_CONT median); paste result block
- [ ] Wed: connect Tableau to the KPI + benchmark extracts; build the **RAG KPI header row** (RAG colour logic + MoM delta arrow)
- [ ] Thu: build the **benchmarking view** — providers ranked, coloured by quartile band, peer-median reference line, worst-N readable
- [ ] Fri: supporting views — national trend with 95% reference line (Q4); Type 1 vs Type 3 (Q5)
- [ ] 🏋️ Sat: assemble all views on one canvas to the spec layout (KPI header on top, benchmark centre, supporting below)
- [ ] 🏋️ Sun: RAG colour + colour-blind-safe pass (position/label, not colour alone); card week 4

## Week 4 (31 Jul – 6 Aug) — polish to spec + ship
- [ ] Mon: source note, period/refresh label, data-quality caveat footer (per spec Design & governance)
- [ ] Tue: titles/captions; verify **every KPI number ties back to a query result** (spot-check vs pasted blocks)
- [ ] Wed: size/overflow check; publish to Tableau Public; confirm it loads correctly logged out
- [ ] Thu: screenshot → `tableau/`; walk the **acceptance checklist** in DASHBOARD_SPEC.md and fix every gap
- [ ] Fri: fill README Findings (3 bullets, each backed by q4/q5/q9/q10)
- [ ] 🏋️ Sat: full professional review against the spec; update root README table with the dashboard link
- [ ] 🏋️ Sun: final polish or rest; card week 5

## Week 5 (7–14 Aug) — catch-up / ship. No new material.
- [ ] Mon–Fri: finish any unticked cards, else polish or rest
- [ ] 🏋️ Sat: final polish; update root README table with dashboard link
- [ ] 🏋️ Sun: **SHIP.** LinkedIn post #2 with screenshot. Card Project 2 week 1.
