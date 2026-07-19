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

## Week 3 (24–30 Jul) — Tableau basics
- [ ] Mon: connect Tableau Public to CSV export of Q3 result; first line chart
- [ ] Tue: bar chart of Q2 (worst breach rates)
- [ ] Wed: trend chart with 95% reference line (Q4)
- [ ] Thu: type comparison chart (Q5)
- [ ] Fri: explore: colors, tooltips, sorting — play, no deliverable
- [ ] 🏋️ Sat: rough dashboard: combine 4 charts on one canvas
- [ ] 🏋️ Sun: dashboard layout pass; card week 4

## Week 4 (31 Jul – 6 Aug) — dashboard polish
- [ ] Mon: add filters (provider, month range)
- [ ] Tue: titles, captions, source note ("Source: NHS England A&E statistics")
- [ ] Wed: mobile/size check, fix overflow
- [ ] Thu: publish to Tableau Public; link works logged out?
- [ ] Fri: screenshot dashboard → `tableau/`
- [ ] 🏋️ Sat: write README findings (3 bullets, each backed by a query)
- [ ] 🏋️ Sun: full professional review; card week 5

## Week 5 (7–14 Aug) — catch-up / ship. No new material.
- [ ] Mon–Fri: finish any unticked cards, else polish or rest
- [ ] 🏋️ Sat: final polish; update root README table with dashboard link
- [ ] 🏋️ Sun: **SHIP.** LinkedIn post #2 with screenshot. Card Project 2 week 1.
