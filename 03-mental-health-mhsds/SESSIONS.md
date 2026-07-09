# Session cards — Project 3: MHSDS capstone (13 Sep – 11 Oct)

4 weeks. This project applies Phase 2 concepts (CTEs, window functions) to a new dataset + reads production code. Retention-focused: retrieval (CTEs resurface week 2), interleaving (both concepts in week 3), elaboration (solve themes using multiple SQL approaches), depth (NHS production code idioms).

**Resume hook (always current):** _starts 13 Sep — Week 1, Mon_

## Analysis themes (refine into concrete questions in week 1)

1. National trend: people in contact with MH services, referrals, care contacts (12+ months)
2. Waiting times: distribution of referral-to-first-contact waits; who waits longest?
3. Geographic pressure: ICBs with highest demand per capita and steepest growth
4. Provider drill-down: for one high-pressure ICB, which providers carry the load?
5. Children & young people vs adult services — diverging trends?

🎨 **Curiosity slot:** the MHSDS measure list is huge — pick any measure that intrigues you.

## Week 1 (13–19 Sep) — data load + reference code + first query

**Learning goal:** Understand MHSDS structure. Translate T-SQL idioms from NHS repo. Build first view.

- [ ] Mon: browse latest MHSDS publication; download main CSV + metadata file; skim README
- [ ] Tue: load into `mhsds_staging` table; row counts by breakdown level (period, org, measure); sanity check
- [ ] Wed: read metadata file in full; shortlist ~10 measure IDs for themes 1–5; note data shape (long-format: period/breakdown/org/measure/value)
- [ ] Thu–Fri: read 2 scripts from [nhsengland/MHSDS](https://github.com/nhsengland/MHSDS) — recommend PreProcessing (T-SQL) and Dashboard measure logic; commit file `/03-mental-health-mhsds/reference_code_notes.md` with 3–5 idioms translated to Postgres (CTEs, dynamic SQL patterns, CASE logic for measures)
- [ ] 🏋️ Sat: build first typed view (`mhsds_national_trends`): measures cast to numeric, dates standardized, handle '*' breakdowns; commit `01_create_views.sql`
- [ ] 🏋️ Sun: write theme 1 query (national trend over 12 months) off the view; commit `03_analysis_theme1.sql`; **card week 2**

## Week 2 (20–26 Sep) — CTE foundations + retrieval + themes 1–2

**Learning goal:** Apply Phase 2 CTE patterns to MH data. Retrieval: solve one Phase 2 query in this context. Theme 2 analysis.

- [ ] Mon–Tue: build `mhsds_icb_provider` views (staging → cleaned ICB + provider breakdowns); load historical months (min 6–12 months if available); commit to `01_create_views.sql`
- [ ] Wed–Thu: theme 2 query (waiting times: distribution of referral-to-first-contact). Use CTE to pipeline: raw data → filter to wait-time measure → aggregate by ICB. Commit `03_analysis_theme2.sql`
- [ ] Fri: **Retrieval check** — go back to Phase 2 Q2 (cost per ICB as % of national); rewrite it using MHSDS data and current measure concepts (theme 2 people count as % of national total). Commit as `03_phase2_retrieval_q2_adapted.sql`
- [ ] 🏋️ Sat: polish theme 1–2 queries; add comments; verify results make sense (do ICBs differ? is demand seasonal?)
- [ ] 🏋️ Sun: **card week 3**

## Week 3 (27 Sep – 3 Oct) — window functions + growth rates + interleaving + elaboration

**Learning goal:** Apply Phase 2 window functions to MH trends. Interleaving: both CTEs + window functions in same session. Elaboration: solve theme 1–2 using window functions alongside CTEs.

- [ ] Mon–Tue: theme 3 query (geographic pressure: ICBs ranked by demand per capita and growth rate). Use window functions: `RANK() OVER (ORDER BY demand_per_capita DESC)`, `LAG()` month-over-month for growth. Commit `03_analysis_theme3.sql`
- [ ] Wed: **Elaboration session** — revisit theme 1 (national trend); write it TWO ways: (1) using CTE pipeline (original way), (2) using window functions (`LAG()` for month-over-month, `SUM() OVER (ORDER BY month)` for cumulative). Commit both versions; compare
- [ ] Thu: theme 4 query (provider drill-down: for top-pressure ICB from theme 3, which providers carry load). Likely combines CTE (filter to ICB) + aggregation + ranking. Commit `03_analysis_theme4.sql`
- [ ] Fri: **Retrieval check** — solve one theme 1–2 query **from scratch, no reference** (rebuild cold)
- [ ] 🏋️ Sat: theme 5 query (CYP vs adult services: split by breakdown, compare trends over time). **Synthesis:** this query naturally combines CTEs (CTE per service type) + window functions (LAG for trend). Commit `03_analysis_theme5.sql`
- [ ] 🏋️ Sun: polish all 5 theme queries; export results to CSV for Tableau; **card week 4**

## Week 4 (4–11 Oct) — synthesis + dashboard + ship

**Learning goal:** Bring all themes into multi-view dashboard. Verify both concepts (CTEs + window functions) work together.

- [ ] Mon–Tue: review all 5 theme queries; build Tableau connection; create 5 separate worksheets (one per theme)
- [ ] Wed: add drill-down actions: national → ICB level → provider level; test clicks work
- [ ] Thu–Fri: dashboard layout (5 charts on canvas); titles, captions, source notes (Source: NHS Digital MHSDS)
- [ ] 🏋️ Sat: final polish; test dashboard interactivity; publish to Tableau Public; take screenshot; update root README with link
- [ ] 🏋️ Sun: **SHIP Sun 11 Oct.** Write Project 3 README with 3–5 key findings backed by the 5 theme queries. **LinkedIn post #4.** Draft capstone reflection.

## Then: Phase 4 (12–26 Oct)
Portfolio polish, full README updates, LinkedIn post #5, **capstone complete Sun 26 Oct**
