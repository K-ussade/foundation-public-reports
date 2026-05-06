# Report Review Flow

## Purpose

This graph shows the review sequence before a public report can be released.

## Mermaid Diagram

```mermaid
flowchart LR
  draft["Report draft or template"]:::workflow --> status["Status label"]:::public
  status --> source["Source review"]:::workflow
  source --> privacy["Privacy and boundary review"]:::private
  privacy --> claims["Claim review"]:::workflow
  claims --> entity["Entity voice review"]:::foundation
  entity --> approval["Human publication approval"]:::foundation
  approval --> release["Released public report"]:::release
  privacy --> blocked["Blocked if forbidden data or sealed IP appears"]:::sealed

  classDef foundation fill:#eaf7ff,stroke:#027a9d,stroke-width:2px,color:#083344;
  classDef public fill:#edf7ed,stroke:#3a7d3a,color:#1f3d1f;
  classDef private fill:#fff7ed,stroke:#c2410c,color:#431407;
  classDef sealed fill:#fff1f2,stroke:#be123c,stroke-width:2px,color:#5f0715;
  classDef release fill:#f4edff,stroke:#6941c6,color:#2f1b63;
  classDef workflow fill:#f8fafc,stroke:#64748b,color:#1f2937;
```

## Interpretation Notes

- Report release requires source, privacy, claim, entity, and publication review.
- Blocked material cannot be paraphrased into public reports.
- Templates and synthetic examples remain not released.

## Boundary Notes

- Donor data, student data, school private data, volunteer data, customer data, private operations, private telemetry, sealed IP, and NEURONA-sensitive details are forbidden.
- Release claims require public evidence and approval.

## Follow-Up Actions

- Use this flow before changing any example into a real report.
- Add correction handling if a published report changes.
