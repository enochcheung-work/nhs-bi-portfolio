# Dashboard specification — A&E 4-Hour Operational Performance

> This is the **acceptance contract** for the Project 1 Tableau dashboard. The build is "done" only
> when every item in the [Acceptance checklist](#acceptance-checklist) is ticked. Treat it like a
> real NHS analytical product handed to a system/ICB team — not a set of loose charts.

## Audience & purpose

Operational A&E performance monitoring for a **system / ICB analyst or performance lead**. One screen
must answer, without scrolling or filtering:

1. Is the system meeting the 4-hour standard right now, and is it improving or deteriorating?
2. **Which providers are failing, and by how much** relative to their peers?

The dashboard is a monitoring and exception-spotting tool, not an exploratory playground. Every element
must earn its place against those two questions.

## Metric definitions (single source of truth)

All metrics use the **same column definitions as `queries/03_analysis_q2.sql`** — Type 1 + Type 2 +
Other A&E department, booked appointments excluded. Do not redefine them in Tableau.

| Metric | Definition | Source columns |
|---|---|---|
| **Attendances** | Total A&E attendances | `ae_attendances_type_1 + ae_attendances_type_2 + ae_attendances_other_dept` |
| **Breaches** | Attendances waiting > 4 hours | `over_4hrs_type_1 + over_4hrs_type_2 + over_4hrs_other_dept` |
| **4-hour performance** | Share admitted/transferred/discharged within 4 hours | `1 − breaches / attendances` |
| **Breach rate** | Complement of performance | `breaches / attendances` |

`COALESCE(...,0)` on every count; `NULLIF(attendances,0)` guards division. TOTAL / England-wide
aggregate rows are excluded at load (see `data/scrape_ae.py`).

## RAG rules

The dashboard RAG-rates 4-hour performance against the national standard. Thresholds are fixed and must
be applied identically in the KPI header and the per-provider views:

| Band | Rule | Meaning |
|---|---|---|
| 🟢 **GREEN** | performance ≥ 95% | Meets the NHS constitutional standard |
| 🟡 **AMBER** | 78% ≤ performance < 95% | Meets the interim recovery target but not the standard |
| 🔴 **RED** | performance < 78% | Below the interim recovery target |

> 95% is the long-standing constitutional standard; 78% is the interim national recovery target. Both
> thresholds are stated on the dashboard so a non-specialist reader understands the colours.

## Data sources (Tableau extracts)

Tableau consumes CSV exports of these query results — no reshaping in Tableau beyond calculated
fields for RAG colour and reference lines:

| View | Query |
|---|---|
| KPI header + per-provider RAG | `queries/03_analysis_q9_kpi.sql` (statements 1 & 2) |
| Benchmarking (rank, quartile, median) | `queries/03_analysis_q10_benchmark.sql` |
| National performance trend | `queries/03_analysis_q4.sql` |
| Type 1 vs Type 3 comparison | `queries/03_analysis_q5.sql` |

## Required views (acceptance list)

### 1. KPI header row
- Headline tile: **national 4-hour performance** for the latest month, coloured by RAG band, with the
  **month-on-month delta** shown as a signed value + up/down arrow.
- Supporting tiles: **total attendances**, **breaches**, and **providers meeting 95%** (as `64 / 188`).
- Latest period is labelled (e.g. "March 2026"). Tiles read at a glance — no axis, no legend.

### 2. Benchmarking view (the core professional element)
- Providers ranked by 4-hour performance, **coloured by quartile band** (Q1 worst … Q4 best).
- **Peer-median reference line** drawn at the national median (78.6% in the current extract).
- A **worst-N callout** (e.g. bottom 10) is directly readable — this is the exception list an analyst acts on.
- Tooltip shows org name, region (`parent_org`), attendances, performance, quartile, rank.

### 3. Supporting views
- **National performance trend** over 12 months with a **95% reference line** (from Q4) — shows direction of travel.
- **Type 1 (major) vs Type 3 (minor)** performance comparison (from Q5) — explains where breaches concentrate.

## Design & governance (minimum bar)

- **Source note**: "Source: NHS England A&E Attendances and Emergency Admissions statistics".
- **Period / refresh label**: the data month the dashboard reflects.
- **Data-quality caveat** (one line): England-wide TOTAL rows excluded; benchmarking excludes providers
  with < 500 monthly attendances (small-denominator noise).
- RAG colours must remain distinguishable for colour-blind readers (use position/label, not colour alone,
  to convey the worst providers).

## Acceptance checklist

The dashboard ships only when all are true:

- [ ] KPI header shows national performance with RAG colour **and** MoM delta arrow.
- [ ] KPI header shows attendances, breaches, and providers-meeting-95 count.
- [ ] Benchmarking view colours providers by quartile band and draws the peer-median reference line.
- [ ] Bottom-N failing providers are readable without interaction.
- [ ] RAG logic on the dashboard matches the thresholds in this spec exactly.
- [ ] Trend view has a 95% reference line; Type 1 vs Type 3 view present.
- [ ] Source note, period label, and data-quality caveat are on the canvas.
- [ ] Every headline number ties back to a query result (spot-check against the pasted result blocks).
- [ ] Published to Tableau Public and **loads correctly when logged out**.
- [ ] Screenshot committed to `tableau/`; link added to the project and root README.
