# Study Plan — 15 weeks (6 Jul → 26 Oct 2026)

**Goal:** NHS BI capstone portfolio — 3 shipped projects, completed by 26 Oct 2026.
**Budget:** ~2 hr weekdays, ~6 hrs weekend days.
**Rule:** skills are learned *inside* projects. Max 20 min tutorial/reading per session, then hands-on against real data.

## Phases

### Phase 0 — Setup (Mon 6 Jul – Wed 9 Jul) ✓
- [x] Install PostgreSQL + a client (pgAdmin or DBeaver)
- [x] Create Tableau Public account
- [x] Push this repo to GitHub, pin it on profile
- [x] Download one month of A&E data, load one table, run one query
- [ ] **LinkedIn post #1:** "Starting an NHS data portfolio, building in public"

### Phase 1 — Project 1: A&E dashboard (Thu 10 Jul – Sun 14 Aug, 5 weeks)
- SQL: joins refresh, GROUP BY/HAVING, CASE, date functions — driven by the 8 analysis questions in [01-ae-attendances/SESSIONS.md](01-ae-attendances/SESSIONS.md)
- Tableau: connect to data, bar/line charts, first dashboard, publish to Tableau Public
- Final week = catch-up/polish only, no new material
- **Ship Sun 14 Aug** → LinkedIn post #2 with dashboard screenshot

### Phase 2 — Project 2: Prescribing costs (Mon 15 Aug – Sun 12 Sep, 4 weeks)
- SQL: **CTEs** (weeks 1–2 with retrieval practice), **window functions** (weeks 3–4: `RANK`, `LAG`, `SUM OVER`), interleaving both concepts
- Tableau: calculated fields, parameters, dashboard actions/filters
- Learning approach: spacing effect (CTEs resurface in week 3–4), elaboration (solve same question both ways), retrieval checks (solve cold Fri/Thu)
- **Ship Sun 12 Sep** → LinkedIn post #3

### Phase 3 — Project 3: MHSDS capstone (Mon 13 Sep – Sun 11 Oct, 4 weeks)
- Read 2–3 scripts from [nhsengland/MHSDS](https://github.com/nhsengland/MHSDS), translate T-SQL idioms to Postgres, credit it in the README
- Full BI workflow: staging tables → cleaned views → analysis queries → multi-view dashboard with drill-down
- Learning approach: apply Phase 2 CTEs to new dataset (retrieval), then add window functions (interleaving), theme 5 synthesizes both concepts
- **Ship Sun 11 Oct** → LinkedIn post #4

### Phase 4 — Polish + showcase (Mon 12 Oct – Sun 26 Oct, 2 weeks)
- Portfolio README polish, screenshots everywhere, project findings drafted from each project README
- **LinkedIn post #5:** capstone portfolio complete
- **Capstone complete Sun 26 Oct**

## Session protocol

1. **Sunday, 15 min — card next week.** Write session cards for the next 5 weekdays + 2 weekend blocks in the project's SESSIONS.md: exact task, exact file. Weekday sessions must start with zero decisions.
2. **Weekday session shape (2 hrs):**
   - 5 min re-entry: read last commit message + the resume hook
   - 110 min: work 2 task-chunks (e.g. data load + sanity check, or two analysis queries)
   - 5 min: commit, tick the cards, write a one-line resume hook
3. **Weekend (6 hrs):** two 3-hr blocks with a real break between. Reserved for high-friction work — bulk data loads, Tableau dashboard build, elaboration/retrieval sessions — that doesn't fit weekday slots.
4. **Streak = commits.** Every session ends in a commit. The GitHub contribution graph is the progress tracker; ticked cards stay visible in SESSIONS.md.
5. **Public accountability:** LinkedIn post at each ship date (5 total, dates above).
6. **Slip rule:** a missed session is skipped, never repaid. Resume at the next card. Two bad weeks in a row → cut project scope (drop analysis questions), never extend the timeline.
7. **Boredom escape hatch:** each project has one "curiosity question" slot. Bored? Chase your own question in the same dataset instead of the card. Counts fully.
