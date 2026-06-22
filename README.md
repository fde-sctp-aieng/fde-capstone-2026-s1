<div align="center">

  # SCTP Capstone
  ### Forward Deployed Engineer (FDE) Simulation · NTU PaCE · Advanced Professional Certificate in AI Engineering

  Seven teams. Seven customers. One shared codebase.
</div>

---

## Briefing — read this first

Welcome. For the next three weeks **you are a forward deployed engineer.** Your team of five is embedded with a (fictional, Singapore-based) customer who has a real problem and a messy real dataset, and your job is to ship a working AI system that solves it — then present it to that customer, who will be skeptical and will push you hard.

- **Pick your engagement.** Your team takes one of the seven customer scenarios below. Everything you need is in your scenario folder: the README, the customer brief, the data, and the shared guides in [`docs/`](docs/).
- **The data is messy on purpose.** Missing fields, contradictions, multiple files to join on dirty keys, mixed units, and Singlish mixed with standard English. Engineering this is the job — don't paste raw data into a model. The model is a *component* of your system, not the system.
- **You own your architecture.** The obvious design may not survive contact with the data. Decide deliberately, keep track of *why*, and be ready on demo day to defend it — including what you tried that failed and where it breaks.
- **Everything flows through this repository.** Claim an issue, branch, commit, open a pull request, get a teammate to review, merge. **No direct pushes to `main`.** Your individual contribution is graded from the Git history, so contribute steadily and review your teammates properly.
- **Demo day is a customer presentation, and it is graded.** You whiteboard your solution live, run a working demo, and answer hard questions. Your system will be run on cases you have not seen.

The full version of this briefing is in [`docs/STUDENT_BRIEFING.md`](docs/STUDENT_BRIEFING.md) — read it before you write any code.

## What this is

This repository is the shared workspace for the capstone of the SCTP Advanced Professional Certificate in AI Engineering. It simulates forward deployed engineering: each team is embedded with a customer, given a real problem and a real dataset, and tasked with shipping a working AI system in three weeks.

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

## Where you commit your code

You work inside **your team's scenario folder** and commit there. You may also improve the shared `core/` library. You do **not** edit the provided `data/`, and you never push to `main`.

```
sctp-fde-capstone/                 # this repository
├── core/                          # shared library — use it, and improve it via PRs
├── docs/                          # shared guides (briefing, data strategy, architecture, presentation)
└── scenarios/
    └── NN-yourteam/               # ← your team works here
        ├── README.md              # your engagement, at a glance
        ├── docs/customer_brief.md # the full brief (read it)
        ├── data/                  # provided datasets — read them, don't "fix" them
        ├── src/                   # ← your system code goes here
        ├── tests/                 # ← your tests
        └── evals/                 # ← your evaluation scripts
```

So, concretely: **your code lands in `scenarios/NN-yourteam/src/` (with `tests/` and `evals/`)**, plus any shared improvements in `core/` — always on a branch, merged via a reviewed pull request into this repo. Never commit into another team's folder, into `data/`, or directly to `main`.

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
  <sub>Built by the teaching team · NTU PaCE</sub>
</div>
