#!/usr/bin/env bash
#
# setup_repo.sh — stand up the SCTP Capstone on GitHub.
# Idempotent: safe to re-run. Requires the GitHub CLI (gh) authenticated
# with `gh auth login`, and git.
#
# Usage:
#   ./setup/setup_repo.sh --org YOUR_ORG --repo sctp-fde-capstone \
#       --students setup/students.csv --visibility private
#
# What it does:
#   1. Creates the repository (if it doesn't exist) and pushes this scaffolding
#   2. Adds students from the CSV as collaborators (push access)
#   3. Protects main: requires 1 approving PR review, blocks direct pushes
#   4. (optional) seeds starter issues per scenario via seed_issues.sh
#
set -euo pipefail

ORG=""; REPO="sctp-fde-capstone"; STUDENTS=""; VIS="private"; SEED="yes"
while [[ $# -gt 0 ]]; do
  case "$1" in
    --org) ORG="$2"; shift 2;;
    --repo) REPO="$2"; shift 2;;
    --students) STUDENTS="$2"; shift 2;;
    --visibility) VIS="$2"; shift 2;;
    --no-seed) SEED="no"; shift;;
    *) echo "Unknown arg: $1"; exit 1;;
  esac
done

command -v gh >/dev/null || { echo "ERROR: GitHub CLI 'gh' not found. Install it and run 'gh auth login'."; exit 1; }
gh auth status >/dev/null 2>&1 || { echo "ERROR: not authenticated. Run 'gh auth login'."; exit 1; }
[[ -n "$ORG" ]] || { echo "ERROR: --org is required (your GitHub org or username)."; exit 1; }

FULL="$ORG/$REPO"
echo "==> Target repository: $FULL  (visibility: $VIS)"

# 1) Create repo if missing
if gh repo view "$FULL" >/dev/null 2>&1; then
  echo "==> Repo already exists, skipping creation."
else
  echo "==> Creating repo..."
  gh repo create "$FULL" --"$VIS" --description "SCTP Capstone — NTU PaCE Advanced Professional Certificate in AI Engineering" --disable-wiki
fi

# 2) Push scaffolding (run from the repo root that contains this setup/ folder)
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT"
if [[ ! -d .git ]]; then
  git init -q
  git branch -M main
fi
git add -A
git commit -q -m "Scaffold SCTP Capstone" || echo "==> Nothing new to commit."
git remote remove origin 2>/dev/null || true
git remote add origin "https://github.com/$FULL.git"
echo "==> Pushing to main..."
git push -u origin main

# 3) Add students as collaborators
if [[ -n "$STUDENTS" && -f "$STUDENTS" ]]; then
  echo "==> Adding collaborators from $STUDENTS ..."
  # CSV format: github_username,full_name  (header row allowed)
  while IFS=, read -r username name _; do
    username="$(echo "$username" | xargs)"
    [[ -z "$username" || "$username" == "github_username" ]] && continue
    echo "    + $username"
    gh api -X PUT "repos/$FULL/collaborators/$username" -f permission=push >/dev/null \
      && echo "      invited/updated" || echo "      WARN: could not add $username (check the username)"
  done < "$STUDENTS"
else
  echo "==> No students file given or file not found; skipping collaborators."
fi

# 4) Protect main: require 1 PR review, block direct pushes
# The protection endpoint needs a single JSON body (not -f form fields), or the
# API rejects it with a 422 type error ("1" is not an integer / null is not an object).
echo "==> Applying branch protection to main..."
gh api -X PUT "repos/$FULL/branches/main/protection" \
  -H "Accept: application/vnd.github+json" \
  --input - >/dev/null <<'JSON' \
  && echo "    main is protected (1 review required, no direct pushes)." \
  || echo "    WARN: branch protection call failed (needs admin rights; some plans require public repo or GitHub Team)."
{
  "required_status_checks": null,
  "enforce_admins": false,
  "required_pull_request_reviews": { "required_approving_review_count": 1 },
  "restrictions": null,
  "allow_force_pushes": false,
  "allow_deletions": false
}
JSON

# 5) Seed starter issues
if [[ "$SEED" == "yes" && -f "setup/seed_issues.sh" ]]; then
  echo "==> Seeding starter issues..."
  bash setup/seed_issues.sh "$FULL" || echo "    WARN: issue seeding had problems."
fi

echo "==> Done. Repo: https://github.com/$FULL"
echo "    Next: confirm students received their invites, and walk the team through the workflow at kickoff."
