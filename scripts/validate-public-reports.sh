#!/usr/bin/env bash
set -u

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

required_files=(
  "README.md"
  "AGENTS.md"
  "CONTRIBUTING.md"
  "SECURITY.md"
  "CHANGELOG.md"
  "docs/architecture.md"
  "docs/report-standard.md"
  "docs/public-private-boundaries.md"
  "docs/status-language.md"
  "docs/review-before-publishing.md"
  "docs/report-types.md"
  "docs/graphs/report-system-map.md"
  "docs/graphs/report-review-flow.md"
  "docs/graphs/public-private-boundary-map.md"
  "docs/graphs/report-to-roadmap-map.md"
  "templates/public-report.template.md"
  "templates/transparency-report.template.md"
  "templates/roadmap-update.template.md"
  "templates/release-note.template.md"
  "templates/review-checklist.template.md"
  "templates/status-table.template.md"
  "examples/README.md"
  "examples/synthetic-public-report-example.md"
  "examples/synthetic-roadmap-update-example.md"
  "scripts/validate-public-reports.sh"
)

required_graph_sections=(
  "## Purpose"
  "## Mermaid Diagram"
  "## Interpretation Notes"
  "## Boundary Notes"
  "## Follow-Up Actions"
)

missing=0

printf "Foundation Public Reports Validation\n"
printf "Root: %s\n\n" "$ROOT_DIR"

for file in "${required_files[@]}"; do
  if [ -f "$ROOT_DIR/$file" ]; then
    printf "PASS  %s\n" "$file"
  else
    printf "FAIL  %s\n" "$file"
    missing=$((missing + 1))
  fi
done

printf "\nGraph Structure Checks\n"

for graph in "$ROOT_DIR"/docs/graphs/*.md; do
  [ -f "$graph" ] || continue
  rel="${graph#$ROOT_DIR/}"
  for section in "${required_graph_sections[@]}"; do
    if grep -qF "$section" "$graph"; then
      printf "PASS  %s contains %s\n" "$rel" "$section"
    else
      printf "FAIL  %s missing %s\n" "$rel" "$section"
      missing=$((missing + 1))
    fi
  done
done

printf "\nSynthetic Example Checks\n"

for example in "$ROOT_DIR"/examples/*.md; do
  [ -f "$example" ] || continue
  rel="${example#$ROOT_DIR/}"
  if grep -Eiq "synthetic|not a real Foundation report|not released" "$example"; then
    printf "PASS  %s is labeled synthetic/not released\n" "$rel"
  else
    printf "FAIL  %s lacks synthetic non-claim language\n" "$rel"
    missing=$((missing + 1))
  fi
done

printf "\nStatus Language Checks\n"

for term in "Planned / Not released" "Scaffolded / Not released" "Released" "Paused" "Deprecated" "Private / Not public"; do
  if grep -R "$term" "$ROOT_DIR"/README.md "$ROOT_DIR"/docs "$ROOT_DIR"/templates >/dev/null; then
    printf "PASS  status language includes %s\n" "$term"
  else
    printf "FAIL  status language missing %s\n" "$term"
    missing=$((missing + 1))
  fi
done

printf "\nBoundary Language Checks\n"

for file in "$ROOT_DIR"/README.md "$ROOT_DIR"/docs/public-private-boundaries.md "$ROOT_DIR"/examples/synthetic-public-report-example.md "$ROOT_DIR"/examples/synthetic-roadmap-update-example.md; do
  rel="${file#$ROOT_DIR/}"
  if grep -qF "donor data" "$file" && grep -qF "student data" "$file" && grep -qF "sealed YOSO-YAi LLC IP" "$file" && grep -qF "security-sensitive NEURONA operational details" "$file"; then
    printf "PASS  %s contains required boundary exclusions\n" "$rel"
  else
    printf "FAIL  %s missing required boundary exclusions\n" "$rel"
    missing=$((missing + 1))
  fi
done

if [ "$missing" -eq 0 ]; then
  printf "\nResult: PASS - foundation public reports repository is complete.\n"
  exit 0
fi

printf "\nResult: FAIL - %s required check(s) failed.\n" "$missing"
exit 1
