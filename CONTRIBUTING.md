# Contributing

## Purpose

Public contributions should improve report standards, templates, synthetic examples, status language, review checklists, graph readability, and validation coverage.

## Contribution Rules

| Area | Rule |
| --- | --- |
| Examples | Use synthetic or placeholder material only. |
| Reports | Do not add real Foundation reports unless publication was explicitly reviewed. |
| Sensitive data | Do not submit donor, student, school, volunteer, customer, telemetry, incident, legal, private operations, or secret material. |
| Claims | Do not add fake model, dataset, Space, report, school, NEURONA, deployment, service, grant, client, or impact claims. |
| Status | Use planned, scaffolded, released, paused, deprecated, or private/not-public. |
| Entity voice | Preserve Foundation independence from YOSO-YAi LLC and YOSOR. |
| Graphs | Update Mermaid maps when report review, roadmap linking, or boundary behavior changes. |

## Pull Request Checklist

- [ ] The change is public-safe.
- [ ] Examples are synthetic or placeholder-based.
- [ ] No private, sealed, donor, student, school, volunteer, customer, telemetry, incident, dataset, model, or secret material is included.
- [ ] No unsupported report, release, model, dataset, Space, school, NEURONA, deployment, service, grant, client, or impact claim is introduced.
- [ ] Affected docs, graphs, templates, and validation checks are updated.
- [ ] `scripts/validate-public-reports.sh` passes.

## Security And Privacy

Do not report secrets, private records, sensitive incidents, or security-sensitive operational details in public issues. Use the private security path in `SECURITY.md`.
