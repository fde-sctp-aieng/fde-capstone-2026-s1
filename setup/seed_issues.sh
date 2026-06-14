#!/usr/bin/env bash
# seed_issues.sh — create a couple of starter issues per scenario so teams
# have an on-ramp and a model of what a good issue looks like.
# Usage: bash setup/seed_issues.sh ORG/REPO
set -euo pipefail
FULL="${1:?Usage: seed_issues.sh ORG/REPO}"

declare -A SCEN=(
 ["01-insureflow"]="InsureFlow"
 ["02-techgrow"]="TechGrow"
 ["03-logisticspro"]="LogisticsPro"
 ["04-healthconnect"]="HealthConnect"
 ["05-retailflow"]="RetailFlow"
 ["06-propmatch"]="PropMatch"
 ["07-citypermits"]="CityPermits"
)

for slug in "${!SCEN[@]}"; do
  name="${SCEN[$slug]}"
  gh issue create -R "$FULL" \
    --title "[$name] Set up data ingestion and validation" \
    --label "task" \
    --body "Build the data layer for $name: load the provided datasets, validate fields, handle missing/dirty values, and join the multiple files on their (dirty) keys. Read your scenario README and docs/DATA_STRATEGY.md first. Definition of done: a clean, trustworthy in-memory representation your system can rely on, with bad records flagged rather than silently dropped." >/dev/null \
    && echo "  + issue: $name data ingestion" || echo "  WARN: issue create failed for $name"

  gh issue create -R "$FULL" \
    --title "[$name] Define success metrics and evaluation" \
    --label "task" \
    --body "Before building the solution, decide how you will measure success for $name and how you will evaluate it on the provided data. Read docs/ARCHITECTURE_CONSTRAINTS.md for the trade-off you must own. Definition of done: a written, agreed evaluation approach and a script stub in evals/." >/dev/null \
    && echo "  + issue: $name evaluation" || echo "  WARN: issue create failed for $name"
done
echo "Seeding complete."
