# CityPermits
### Building & Renovation Approvals (Singapore)

## The engagement
Screen HDB/URA/BCA permit applications, flag compliance issues citing the rule, and route to the right agency. Never auto-approve under uncertainty.

## Your data
`data/citypermits_applications_sg.txt`

Read the Singapore context notes in `../../docs/sg_context_layer.txt` where applicable, and your full customer brief in `docs/customer_brief.md`.

## Technical shape
Rule-based screening / routing

## Folder layout
```
07-citypermits/
├── README.md        # this file
├── src/             # your system code
├── tests/           # your tests
├── evals/           # evaluation scripts + results
├── data/            # provided dataset (do not commit real data)
└── docs/            # customer brief, design decisions
```

## Definition of done
A working system that runs on the provided dataset, an evaluation showing it meets the success metric, and a clear demo for the customer (your instructor) on presentation day. See the root `CONTRIBUTING.md` for how to contribute, and remember every team member must meet the individual contribution bar.


## Data tiers (read `../../docs/DATA_STRATEGY.md`)
- **Clean** dataset: start here, build a working baseline.
- **`*_messy`** dataset: released mid-build — missing fields, contradictions, dirty humans, stripped answer labels. This is where the real work is.
- **the held-out production set (instructor-held, not in this repo)**: held out by the instructor; your finished system is run against it live on demo day. You will not see it in advance.


## Presenting your work
Before demo day, read the presentation materials in `../../docs/`:
- `TEAM_PRESENTATION_GUIDE.md` — how to present, and how to whiteboard your solution live
- `WHITEBOARD_BY_PROJECT.md` — what your board should show and which hard case to trace
- `PRESENTATION_RUBRIC.md` — how the presentation is judged and the day-of checklist

## Engineering note (hard data)
Your `*_hard` and multi-file CSV data is not clean and will not yield to a single model call. Expect thousands of rows, broken structure, multiple files to join on messy keys, mixed units and formats, and signals you must compute by aggregating across the whole dataset. Build a real pipeline: ingest and validate, normalise and join, compute what needs computing, and use the model only for the judgement layer it is actually good at. If you find yourself pasting raw data into a prompt, stop and engineer it first.

## Before you design
Read `../../docs/ARCHITECTURE_CONSTRAINTS.md` for your scenario. The obvious architecture (the one a model will hand you from the brief) is the wrong one here, and it will fail on the real constraints. Your customer will not ask whether your design is reasonable; they will ask why you chose it over the alternative, what you tried that failed, and where it breaks. Design accordingly.

## Singlish in your data
The human-written fields contain Singlish mixed with standard English, as real Singapore input does. See `../../docs/SINGLISH_GLOSSARY.md`. Note that several red-flag cases are written in Singlish on purpose: a system tuned only to formal English will miss them.
