# Study Plan — 20 weeks (13 Jul → 29 Nov 2026)

**Goal:** NHS BI Analyst-ready portfolio — 3 shipped projects, applying from ~23 Nov 2026.
**Budget:** ~1 hr weekdays, ~3 hrs weekend days. Plan assumes some sessions get missed — that's built in.
**Rule:** skills are learned *inside* projects. Max 20 min tutorial/reading per session, then hands-on against real data.

## Phases

### Phase 0 — Setup (Mon 13 Jul – Sun 19 Jul)
- [ ] Install PostgreSQL + a client (pgAdmin or DBeaver)
- [ ] Create Tableau Public account
- [ ] Push this repo to GitHub, pin it on profile
- [ ] Download one month of A&E data, load one table, run one query
- [ ] **LinkedIn post #1:** "Starting an NHS data portfolio, building in public"

### Phase 1 — Project 1: A&E dashboard (Mon 20 Jul – Sun 23 Aug, 5 weeks)
- SQL: joins refresh, GROUP BY/HAVING, CASE, date functions — driven by the 8 analysis questions in [01-ae-attendances/SESSIONS.md](01-ae-attendances/SESSIONS.md)
- Tableau: connect to data, bar/line charts, first dashboard, publish to Tableau Public
- Final week = catch-up/polish only, no new material
- **Ship Sun 23 Aug** → LinkedIn post #2 with dashboard screenshot

### Phase 2 — Project 2: Prescribing costs (Mon 24 Aug – Sun 4 Oct, 6 weeks)
- SQL: **CTEs** (weeks 1–2), **window functions** (weeks 3–4: `RANK`, `LAG`, `SUM OVER`), indexes when queries crawl
- Tableau: calculated fields, parameters, dashboard actions/filters
- Final week = catch-up/polish only
- **Ship Sun 4 Oct** → LinkedIn post #3

### Phase 3 — Project 3: MHSDS capstone (Mon 5 Oct – Sun 15 Nov, 6 weeks)
- Read 2–3 scripts from [nhsengland/MHSDS](https://github.com/nhsengland/MHSDS), translate T-SQL idioms to Postgres, credit it in the README
- Full BI workflow: staging tables → cleaned views → analysis queries → multi-view dashboard with drill-down
- Final week = catch-up/polish only
- **Ship Sun 15 Nov** → LinkedIn post #4

### Phase 4 — Polish + launch (Mon 16 Nov – Sun 29 Nov, 2 weeks)
- Portfolio README polish, screenshots everywhere, CV bullets drafted from each project README
- **LinkedIn post #5:** full portfolio
- **Start applying ~Mon 23 Nov**

## Session protocol (the ADHD part — follow this, not motivation)

1. **Sunday, 15 min — card next week.** Write one session card per line in the project's SESSIONS.md: exact task, exact file. Weekday sessions must start with zero decisions.
2. **Weekday session shape (1 hr):**
   - 5 min re-entry: read last commit message + the resume hook
   - 45 min: work the card
   - 10 min: commit, tick the card, write a one-line resume hook (e.g. "next: add region join to 03_analysis.sql")
3. **Weekend (3 hrs):** two blocks with a real break between. Reserved for high-friction work — data loading, dashboard layout — that doesn't fit 1-hr slots.
4. **Streak = commits.** Every session ends in a commit. The GitHub contribution graph is the progress tracker; ticked cards stay visible in SESSIONS.md.
5. **Public accountability:** LinkedIn post at each ship date (5 total, dates above).
6. **Slip rule:** a missed session is skipped, never repaid. Resume at the next card. Two bad weeks in a row → cut project scope (drop analysis questions), never extend the timeline.
7. **Boredom escape hatch:** each project has one "curiosity question" slot. Bored? Chase your own question in the same dataset instead of the card. Counts fully.
