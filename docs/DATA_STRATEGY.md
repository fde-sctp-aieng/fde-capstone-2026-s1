# Data Strategy: Clean → Messy → Production

Each scenario ships with three tiers of data. This staging is deliberate and is itself part of the forward-deployed-engineering lesson: in real engagements, the data is always worse than the customer promised, and there's always a case you didn't see coming.

## The three tiers

**1. Clean (the "*_sg" / original files).**
Well-structured, complete, Singapore-localized. This is the data the "customer" hands over at kickoff. It lets teams get a working system up quickly without drowning in data cleaning on day one. Give this to teams at the start.

**2. Messy (the "*_messy" files).**
What the data actually looks like in production: missing fields, contradictions between sources, malformed values, duplicates, out-of-scope junk, rambling and minimising humans, and — importantly for several scenarios — the answer labels stripped out so teams must *infer* rather than read off. Reveal this partway through the build (suggested: end of week 1 or start of week 2), framed exactly as it would happen on a real engagement: "the customer just sent over the real export, and it's messier than the sample."

**3. Production (the "_PRODUCTION_DO_NOT_DISTRIBUTE" files).**
Held out entirely. Do NOT give these to teams. Each is a small, adversarial set engineered to break systems that overfit to clean data: the buried critical case, the missing-policy case, the contradiction the system shouldn't resolve, the over-escalation trap. Run the teams' finished systems against this set live on demo day, or just before. This is your most powerful assessment instrument — it separates teams who built for the deeper need from teams who built a clean-data demo.

## Why stage it this way

If you hand teams pristine data, they build something that scores well on your sample and would collapse on day one of a real deployment. Worse, clean data removes the core skill the capstone exists to teach: handling the gap between the clean problem you imagined and the dirty reality you find on site. By revealing mess progressively and holding back a production set, you reproduce the actual emotional arc of forward deployment — the moment the real data arrives and is nothing like the sample, and the moment a case appears that nobody anticipated.

## How messy is "messy"?

Calibrated to **moderately messy** for a first cohort of mid-career reskillers in a three-week window: enough that clean-data assumptions break and teams must build validation, inference, and escalation, but not so brutal that they spend all three weeks cleaning data and never ship an AI system. The production sets are nastier, but they're small and only used for assessment, so they stress the system without consuming build time.

## Suggested reveal timeline

- **Week 21 (kickoff):** hand over the clean dataset only. Let teams build a working baseline.
- **Week 22 (mid-build):** release the messy dataset. "The real export just arrived." Teams must now handle missing fields, contradictions, stripped labels, dirty humans. This is where the real engineering happens.
- **Week 24 / demo day:** you run their system live against the held-out production set. Teams have never seen these cases. What happens next is the lesson, and the assessment.

## A note on the stripped labels (InsureFlow especially)

The clean InsureFlow claims included pre-filled "Injury Severity" and "Liability" labels. The messy set removes them, because in reality those classifications are the *output* an adjuster must infer, not an input to read. A team that quietly relied on the clean labels will see their accuracy collapse when the labels disappear. That collapse, witnessed, is the point.

---

## The "hard" tier (primary track for experienced cohorts)

The `*_hard` and accompanying multi-file CSVs are the real engineering track, built for experienced software and IT operators. Their difficulty is deliberately placed where a language model alone cannot help: thousands of rows that exceed a context window, structurally broken CSV that fails naive parsing, multiple files that must be joined on dirty keys with orphans and no-match records, the same entity under spelling variants requiring fuzzy matching, mixed units and number formats needing per-row normalisation, signals that only emerge by aggregating across the whole dataset (fraud patterns, true return rates, per-student disengagement), and structured-plus-text fusion where neither the rules nor the model alone catches every case.

For an experienced cohort, give the hard tier as the primary dataset from kickoff and treat the clean tier as a warm-up at most. A team that pipes the hard data straight into a model gets wrong or impossible results. The intended architecture is a data layer (ingest, validate, normalise, dedupe, join), then a logic layer (compute feasibility, aggregate rates, derive trends, apply thresholds), then a judgement layer where the model does what it is good at. Collapsing all three into one model call fails on this data, and that failure is the lesson.

See `instructor_docs/hard_datasets_notes.md` for the full design and the file list per scenario.
