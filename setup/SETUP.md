# Setup Guide
## Standing Up The Capstone On GitHub

You set up one repository for the whole cohort. The students work inside it; they do not create anything. This takes about fifteen minutes. There are two ways to do it: drive it through Claude Code, or run the script yourself.

## What you need first

A GitHub organisation or account to host the repository, ideally an NTU PaCE or NGenuity org. The GitHub CLI installed and authenticated, which means running `gh auth login` once. The list of your students' GitHub usernames, in a CSV. And this scaffolding, which is the folder this file sits in.

Prepare your students file by copying `setup/students.example.csv` to `setup/students.csv` and filling in one row per student with their GitHub username and name. The username is what matters; the name is just for your reference.

## Option A: drive it through Claude Code (recommended)

Open this folder in Claude Code. Because there is a `CLAUDE.md` at the root, Claude Code already understands what this repository is and what the setup involves. Tell it something like: "Set up this capstone repository on GitHub under the org NGENUITY, named ngenuity-fde-capstone, private, using setup/students.csv." Claude Code will confirm the details with you, then run the setup script, which creates the repo, pushes the scaffolding, adds your students, protects the main branch, and seeds starter issues. Confirm the values when it asks, because creating a repo and adding people is not something to guess at.

If anything fails, Claude Code can read the error and fix it, for example a mistyped username or a permissions issue, which is the main reason this path is easier than running the script blind.

## Option B: run the script yourself

From this folder, run:

```
./setup/setup_repo.sh --org YOUR_ORG --repo ngenuity-fde-capstone \
    --students setup/students.csv --visibility private
```

The script is idempotent, so if something goes wrong partway you can fix it and run it again without making a mess. It will create the repository if it does not exist, push the scaffolding, add each student as a collaborator with push access, protect the main branch so it requires one approving pull request review and rejects direct pushes, and seed a couple of starter issues per scenario.

Use `--visibility public` instead if you want students to have a visible contribution graph for their portfolios, which is a nice benefit, but get their consent first since the repo and their activity become public.

## What the setup produces

One repository, with the seven scenario folders, the shared core library, all the docs, and the issue and pull request templates already in place. Your 35 students added as collaborators. The main branch protected, which is the single setting that forces the whole branch-and-pull-request workflow. And a starter issue or two in each scenario so teams have an on-ramp.

## The one setting that matters most

Branch protection on main. It is what physically blocks direct pushes and makes every change flow through a reviewed pull request. The script applies it for you. If the call fails, it is almost always because branch protection on private repositories needs GitHub Team or an equivalent plan, or because your account lacks admin rights on the org. If you hit that, either use a plan that supports it, make the repo public, or apply the protection by hand in the repository settings under Branches. Without branch protection, the workflow is voluntary, and voluntary is not the lesson.

## After setup

Confirm your students received and accepted their repository invitations before kickoff, because an unaccepted invite means they cannot push on day one. Then, at the kickoff session, walk the whole cohort through the workflow live and have each of them make one branch and one pull request on a scratch task, so the first time they meet the workflow is with you in the room. The facilitator run-sheet for that session is in `instructor_docs/kickoff_briefing.md`.

## A note on the held-out data

Each scenario's `data/` folder contains a file named `_PRODUCTION_DO_NOT_DISTRIBUTE`. These are the assessment cases you run on demo day. They are in the repository for your convenience, but you should remove them before students gain access, or keep the repository structured so students never need to open them. The `CLAUDE.md` instructs Claude Code never to open or reveal these, but the simplest safeguard is to hold them separately. Decide which approach you prefer before you push.
