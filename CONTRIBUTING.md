# Contributing to the NGenuity FDE Capstone

Welcome. This repository is how we work together as forward deployed engineers. Everything you build for your scenario lives here, and everything you do here is visible to your team, your instructors, and your future self looking back at what you shipped. Read this once, fully, before you write any code.

## The Golden Rule

You never push directly to `main`. Ever. The `main` branch is protected and will reject direct pushes. All work flows through branches and pull requests. If this feels like friction at first, good. That friction is the system working. It is what keeps the shared codebase from breaking and what makes everyone's contribution visible and reviewable.

## The Workflow, Step by Step

### 1. Find or create an issue

Before you write code, there should be an issue describing the work. Check the Issues tab. If what you want to do is already there, assign it to yourself so the team knows you've picked it up. If it isn't there, create it using one of our templates (Feature, Bug, or Task). A good issue says what needs doing and why, in a few sentences. No silent work: if you're building it, there's an issue for it.

### 2. Create a branch

Branch off the latest `main`. Name your branch with your team number, a slash, and a short description in kebab-case:

```
git checkout main
git pull
git checkout -b 03-logisticspro/add-capacity-checker
```

The team number prefix keeps everyone's branches organised in a repo shared by seven teams.

### 3. Do the work and commit

Commit in small, logical chunks. Each commit message should complete the sentence "If applied, this commit will...":

Good: `Add weight-capacity check to route validator`
Good: `Fix off-by-one error in delivery window comparison`
Bad: `stuff`
Bad: `fixed it`
Bad: `asdfasdf`

Your commit messages are part of your assessed contribution. Write them like a professional who expects a teammate to read them.

### 4. Open a pull request

When your work is ready, push your branch and open a pull request against `main`. Fill in the pull request template completely. Link the issue your PR closes by writing `Closes #42` in the description, which makes the issue close automatically when the PR merges.

Keep pull requests focused. One PR should do one coherent thing. A giant PR that changes forty files is hard to review and will slow your team down. Small, frequent PRs are the professional norm.

### 5. Get your work reviewed

Your pull request needs at least one approving review from a teammate before it can merge. This is not a formality. Your reviewer should actually read your code, and ideally run it. While you wait, go review someone else's PR. Reviewing is half the job.

### 6. Respond to review, then merge

If your reviewer requests changes, make them on the same branch and push again; the PR updates automatically. Once you have approval, merge the PR and delete the branch. Your work is now part of the shared history. The linked issue closes itself.

## How to Review Someone Else's Pull Request

You are required to review your teammates' work, and the quality of your reviews is graded. A real review does at least one of these:

Catches a bug or a problem before it reaches main.

Asks a genuine clarifying question about a choice you don't understand.

Suggests a concrete improvement.

Confirms you actually ran or read the code carefully and it does what it claims.

A review that just says "LGTM" with no engagement is not a real review and will not count toward your requirement. Imagine you're the one who has to maintain this code later. Review accordingly.

## Working With the Shared `core/` Library

The `core/` folder holds utilities every team can use: a model-call wrapper, a shared evaluation harness, common data loaders. You are encouraged to use these rather than reinventing them, and you are required to contribute to shared code at least once. If you build something genuinely reusable, propose moving it into `core/` so other teams benefit. Improving shared infrastructure is some of the highest-value work an engineer does.

Be careful with `core/`: a change there affects every team. Test thoroughly, write a clear PR, and expect closer review.

## Your Minimum Contribution

By the end of the capstone, each of you must individually have:

- At least 8 meaningful commits
- At least 3 pull requests authored, each closing an issue
- At least 3 substantive code reviews on teammates' PRs
- At least 2 issues created
- At least 1 contribution to shared code (or a documented reason it wasn't needed)

These are floors, not targets. Contribute steadily across the weeks. A contribution graph that's empty for three weeks and then explodes in the final two days tells a story, and it's not a flattering one.

## Code Style

Python, following PEP 8. Keep functions small and named clearly. Comment the why, not the obvious what. Include a short docstring on anything non-trivial. If you add a dependency, add it to your scenario's `requirements.txt` and mention it in your PR.

## If You Break `main`

It happens. If a merge breaks the main branch, don't panic and don't hide it. Tell your team, open an issue, and fix it quickly with a follow-up PR. Owning a mistake and fixing it cleanly is more professional than pretending it didn't happen. This, too, is part of what we're learning.

## Questions

Open an issue with the `question` label, or raise it in the cohort channel. Asking a good question in the open helps everyone, because someone else almost certainly has the same one.
