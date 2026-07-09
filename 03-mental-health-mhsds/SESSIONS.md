# Session cards — Project 3: MHSDS capstone (26 Sep – 6 Nov)

Week 1 pre-carded; card the rest each Sunday. By now the protocol is habit — this project is about **depth**: layered SQL and a dashboard that could sit in an NHS interview.

**Resume hook (always current):** _starts 26 Sep — card 1_

## Analysis themes (refine into concrete questions in week 1)

1. National trend: people in contact with MH services, referrals, care contacts (12+ months)
2. Waiting times: distribution of referral-to-first-contact waits; who waits longest?
3. Geographic pressure: ICBs with highest demand per capita and steepest growth
4. Provider drill-down: for one high-pressure ICB, which providers carry the load?
5. Children & young people vs adult services — diverging trends?

🎨 **Curiosity slot:** the MHSDS measure list is huge — pick any measure that intrigues you.

## Week 1 (26 Sep – 2 Oct) — data + reference code
- [ ] Mon: browse latest publication; download main CSV + metadata file
- [ ] Tue: load into `mhsds_staging`; row counts by breakdown level
- [ ] Wed: read metadata file; shortlist ~10 measure IDs for the themes above
- [ ] Thu: read one script from nhsengland/MHSDS (start with PreProcessing); note 3 idioms
- [ ] Fri: read one dashboard script from the repo; note how they structure measure logic
- [ ] 🏋️ Sat: build first typed view (national measures, dates cast, '*' handled)
- [ ] 🏋️ Sun: first trend query off the view; card week 2

## Weeks 2–6 — card on Sundays
- Week 2: ICB + provider views; load back-months; themes 1–2 queries
- Week 3: themes 3–4; window functions for growth rates
- Week 4: theme 5 + best-of queries into Tableau; start multi-view dashboard
- Week 5: dashboard drill-down actions (national → ICB → provider), polish
- Week 6 (31 Oct – 6 Nov): catch-up/polish only. **SHIP Sun 6 Nov.** LinkedIn post #4.

## Then: Phase 4 (7–20 Nov)
Portfolio polish, findings from READMEs, LinkedIn post #5, **capstone complete ~13 Nov**.
