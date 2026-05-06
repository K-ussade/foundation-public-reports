# Report To Roadmap Map

## Purpose

This graph shows how public reports may summarize roadmap status without creating unsupported release claims.

## Mermaid Diagram

```mermaid
flowchart LR
  roadmap["foundation-public-roadmap"]:::release --> status["Reviewed status entries"]:::public
  status --> draft["Roadmap update draft"]:::workflow
  draft --> review["Report review checklist"]:::workflow
  review --> approval["Human publication approval"]:::foundation
  approval --> report["Public roadmap report"]:::release
  draft --> downgrade["Downgrade to planned/scaffolded wording if evidence is missing"]:::public

  classDef foundation fill:#eaf7ff,stroke:#027a9d,stroke-width:2px,color:#083344;
  classDef public fill:#edf7ed,stroke:#3a7d3a,color:#1f3d1f;
  classDef release fill:#f4edff,stroke:#6941c6,color:#2f1b63;
  classDef workflow fill:#f8fafc,stroke:#64748b,color:#1f2937;
```

## Interpretation Notes

- Reports may summarize roadmap entries only when statuses agree.
- Missing evidence should be handled by planned/scaffolded wording.
- Human approval is required before a real roadmap report is released.

## Boundary Notes

- Roadmap summaries must not expose private operations, private timelines, donor data, student data, sealed IP, or security-sensitive NEURONA operational details.
- A roadmap entry is not proof of a released artifact unless it links to a reviewed public release.

## Follow-Up Actions

- Reconcile reports with roadmap status before publishing.
- Add report links back to roadmap entries after approval.
