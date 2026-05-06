# Report System Map

## Purpose

This graph shows how report standards, templates, synthetic examples, review, and public artifacts relate.

## Mermaid Diagram

```mermaid
flowchart LR
  subgraph repo["foundation-public-reports"]
    standards["Report standards"]:::public
    templates["Report templates"]:::public
    examples["Synthetic examples"]:::public
    validator["Validation script"]:::workflow
  end

  subgraph review["Human Review"]
    privacy["Privacy review"]:::private
    claims["Claim review"]:::workflow
    approval["Publication approval"]:::foundation
  end

  subgraph public["Public Artifacts"]
    roadmap["Public roadmap"]:::release
    safety["Safety notes"]:::release
    reports["Reviewed public reports"]:::release
  end

  standards --> templates
  templates --> examples
  examples --> validator
  validator --> privacy
  privacy --> claims
  claims --> approval
  approval --> reports
  roadmap --> reports
  safety --> reports

  classDef foundation fill:#eaf7ff,stroke:#027a9d,stroke-width:2px,color:#083344;
  classDef public fill:#edf7ed,stroke:#3a7d3a,color:#1f3d1f;
  classDef private fill:#fff7ed,stroke:#c2410c,color:#431407;
  classDef release fill:#f4edff,stroke:#6941c6,color:#2f1b63;
  classDef workflow fill:#f8fafc,stroke:#64748b,color:#1f2937;
```

## Interpretation Notes

- This repo provides structure and synthetic examples.
- Reviewed public reports require privacy, claim, and publication review.
- Roadmap and safety-note links are dependencies, not proof of real reports.

## Boundary Notes

- Private Foundation operations, donor data, student data, volunteer data, customer data, private telemetry, sealed IP, and NEURONA-sensitive details are excluded.
- Synthetic examples do not represent real Foundation reports.

## Follow-Up Actions

- Link real public reports only after human approval.
- Keep status language synchronized with roadmap updates.
