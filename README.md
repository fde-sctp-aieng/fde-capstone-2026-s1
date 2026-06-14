<div align="center">
  <img src="docs/assets/ngenuity-fde-logo.svg" alt="NGenuity FDE Capstone" width="420"/>

  # NGenuity FDE Capstone
  ### Forward Deployed Engineer Simulation · NTU PaCE · Advanced Professional Certificate in AI Engineering

  Seven teams. Seven customers. One shared codebase.
</div>

---

## What this is

This repository is the shared workspace for the capstone of the SCTP Advanced Professional Certificate in AI Engineering. It simulates forward deployed engineering: each team is embedded with a (fictional, Singapore-based) customer, given a real problem and a real dataset, and tasked with shipping a working AI system in three weeks.

Everything here works the way a professional engineering team works. Issues track the work. Branches and pull requests move it forward. Code review gates every merge. Your contribution is visible, and it counts.

## The seven engagements

| # | Customer | Sector | The problem |
|---|----------|--------|-------------|
| 01 | **InsureFlow** | Motor insurance (SG) | Cut claim document review from 3 hours to 45 minutes |
| 02 | **TechGrow** | EdTech / SkillsFuture | Catch struggling learners before they drop out |
| 03 | **LogisticsPro** | Last-mile delivery (SG) | Feasible route assignment + flag the impossible |
| 04 | **HealthConnect** | GP clinics (SG) | Faster intake triage without missing emergencies |
| 05 | **RetailFlow** | Fashion e-commerce (SG) | Cut a 35% return rate by getting fit right |
| 06 | **PropMatch** | Property (SG) | Match buyers to HDB / condo / landed homes |
| 07 | **CityPermits** | Building permits (SG) | Screen and route renovation & development permits |

## Start here
New to the capstone? Read [`docs/STUDENT_BRIEFING.md`](docs/STUDENT_BRIEFING.md) first.

## Getting started

1. Read [`CONTRIBUTING.md`](CONTRIBUTING.md) fully. It explains the workflow you must follow.
2. Find your team's folder under [`scenarios/`](scenarios/).
3. Read your scenario's `README.md` and customer brief in its `docs/` folder.
4. Look at the open issues for your scenario. Claim one. Branch. Build. Open a PR. Review a teammate's.

## Repository layout

```
ngenuity-fde-capstone/
├── core/          # Shared utilities — use them, improve them
├── scenarios/     # One folder per team
└── docs/          # Shared design docs and brand assets
```

## The rules that matter

- No direct pushes to `main`. Branch and PR, always.
- Every PR needs an approving review from a teammate before merge.
- Every student meets the minimum contribution bar (see CONTRIBUTING.md).
- No real personal data, no secrets, no API keys committed. Ever.

## A word on the data

Every dataset in this repository is **synthetic** and built for Singapore contexts: SGD, local planning areas, MRT lines, HDB and condo realities, local clinic and regulatory norms. It is realistic on purpose, but it is fictional. No real person's data appears anywhere here.

---


## Presenting your work

Demo day is a customer presentation, and it is graded. Read these before you build your slides:
- [`docs/TEAM_PRESENTATION_GUIDE.md`](docs/TEAM_PRESENTATION_GUIDE.md) — presenting, and whiteboarding your solution live
- [`docs/WHITEBOARD_BY_PROJECT.md`](docs/WHITEBOARD_BY_PROJECT.md) — what to draw and which hard case to trace, per scenario
- [`docs/PRESENTATION_RUBRIC.md`](docs/PRESENTATION_RUBRIC.md) — how it's judged, plus a day-of checklist

The whiteboard, not the slides, is where you prove you understand your own system.

And before you design anything, read [`docs/ARCHITECTURE_CONSTRAINTS.md`](docs/ARCHITECTURE_CONSTRAINTS.md): the obvious, model-generated architecture is the wrong one for every scenario, on purpose.

---

<div align="center">
  <sub>Built by the NGenuity Lab teaching team · NTU School of Materials Science & Engineering · NTU PaCE</sub>
</div>
