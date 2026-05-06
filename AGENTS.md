# AGENTS.md

This file governs Codex work inside `foundation-public-reports`.

## Repository Role

`foundation-public-reports` is a public-safe report template and synthetic example repository for Foundation-aligned public reporting.

It is not a repository for real unreviewed Foundation reports, donor records, student data, private operations, private telemetry, model artifacts, dataset artifacts, sealed IP, or proof of deployment.

## Authority

- The 218 Network Foundation owns Foundation-aligned public reporting standards.
- Human Foundation governance, privacy, reporting, and publication authority remains upstream.
- Codex may draft templates, standards, synthetic examples, Mermaid diagrams, and validation checks.
- Codex is not governance, legal, release, publication, impact, monetization, or reporting authority.

## Public Boundary

Allowed:

- report standards;
- report templates;
- synthetic examples;
- public status language;
- public-safe Mermaid diagrams;
- links to reviewed public artifacts.

Forbidden:

- real Foundation reports unless explicitly approved;
- donor data;
- student data;
- school private data;
- volunteer data;
- private Foundation operations;
- customer data;
- private telemetry;
- private incident records;
- private training corpora;
- model weights;
- dataset files;
- private evaluations;
- sealed YOSO-YAi LLC IP;
- secrets, tokens, and API keys;
- exact sensitive infrastructure locations;
- security-sensitive NEURONA operational details.

## Writing Rules

- Label examples as synthetic.
- Label statuses as planned, scaffolded, released, paused, deprecated, or private/not-public.
- Do not claim models, datasets, Spaces, schools, NEURONA deployments, services, reports, outcomes, grants, or impact unless reviewed public artifacts exist.
- Keep Foundation, company, product, and personal portfolio voices separate.
- Update graphs when report flow, roadmap linkage, or boundary behavior changes.

## Validation

Before final response after edits:

1. Run `scripts/validate-public-reports.sh`.
2. Check `git status --short`.
3. State validation result and residual human review needs.
