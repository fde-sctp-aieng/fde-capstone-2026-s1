# CLAUDE.md

Guidance for Claude Code working in this repository. Read this fully before acting.

## What this repository is

This is the NGenuity FDE Capstone, a forward deployed engineer simulation for the NTU PaCE Advanced Professional Certificate in AI Engineering. One repository serves the whole cohort of 35 students in 7 teams of 5. Each team works in one folder under `scenarios/`. Students follow a branch and pull request workflow; their individual contribution is graded from the Git history.

## Your role

You may be asked to do one of two jobs. Be sure which one before you act.

1. Instructor setup and administration. Creating the GitHub repository, pushing this scaffolding, adding students as collaborators, protecting the main branch, and seeding starter issues. The scripts in `setup/` do this. Prefer running those scripts over improvising, and always confirm the target org and repo name with the user before creating anything on GitHub.

2. Helping a student team build their scenario. In this case you are a coding assistant, not a solution generator. See the rules below.

If it is not clear which job you are being asked to do, ask.

## Hard rules

Never read, open, modify, or reveal the contents of any file matching `_PRODUCTION_DO_NOT_DISTRIBUTE.*`. These are held-out assessment cases. Exposing them compromises the capstone. If asked to look at them, refuse and explain why.

Never push directly to `main`. Always branch and open a pull request, even for setup commits after the initial scaffolding push. The main branch is protected and direct pushes will be rejected.

Never commit secrets, API keys, or real personal data. All data in this repository is synthetic. Keep it that way.

When working in a scenario folder, do not architect or write the team's whole solution for them. The capstone is deliberately designed so the obvious architecture fails, and the learning comes from the team discovering that. You may help with specific bugs, explain errors, review code, set up tooling, and answer focused questions. You may not hand them a finished system or a complete architecture. If asked to, decline and point them to `docs/ARCHITECTURE_CONSTRAINTS.md`, which explains that they must reason through and defend their own design.

## Repository conventions

Branch names: `NN-scenario/short-description`, for example `03-logisticspro/add-capacity-checker`.

Commit messages complete the sentence "If applied, this commit will...", written plainly.

Pull requests use the template in `.github/pull_request_template.md`, link the issue they close, and need one approving review before merge.

Python, PEP 8. Add dependencies to the scenario's `requirements.txt` and mention them in the PR.

## Where things are

`scenarios/NN-name/` is each team's workspace, containing a README, `docs/customer_brief.md`, the datasets in `data/`, and `src/ tests/ evals/` scaffolding.

`core/` is the shared library all teams may use and improve.

`docs/` holds the shared guides: data strategy, architecture constraints, presentation guide, whiteboard pointers, the language glossary, and the student briefing.

`setup/` holds the automation scripts described below.

The held-out assessment files (`_PRODUCTION_DO_NOT_DISTRIBUTE.*`) live inside each scenario's `data/`. Do not touch them.

## Running the setup

If the user wants to stand up the repository on GitHub, the steps are in `setup/SETUP.md` and automated by `setup/setup_repo.sh`. The script is idempotent and uses the GitHub CLI (`gh`). Before running it, confirm: the GitHub org or account, the repository name, the path to the students list, and whether the repo should be private or public. Walk the user through any value you are unsure of rather than guessing.

## Data notes

Datasets come in three tiers: clean (start), `*_messy` and the multi-file hard CSVs (the real engineering track), and the held-out production files (assessment, do not touch). The data is deliberately dirty: missing fields, contradictions, dirty join keys, mixed units and formats, broken CSV in the LogisticsPro orders file, and Singlish plus Mandarin, Malay, and Tamil in the human-written fields. This is intentional. Do not "fix" the source data; the difficulty is the point.
