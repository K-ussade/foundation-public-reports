# Public/Private Boundary Map

## Purpose

This graph shows public, private, and sealed boundaries for report materials.

## Mermaid Diagram

```mermaid
flowchart TB
  subgraph public["Public"]
    standards["Report standards"]:::public
    templates["Templates"]:::public
    synthetic["Synthetic examples"]:::public
    status["Status tables"]:::public
  end

  subgraph private["Private"]
    donor["Donor records"]:::private
    student["Student records"]:::private
    operations["Private Foundation operations"]:::private
    telemetry["Private telemetry"]:::private
  end

  subgraph sealed["Sealed"]
    models["Model weights"]:::sealed
    data["Dataset files"]:::sealed
    ip["Sealed YOSO-YAi LLC IP"]:::sealed
    neurona["Security-sensitive NEURONA details"]:::sealed
  end

  donor -. blocked .-> public
  student -. blocked .-> public
  operations -. blocked .-> public
  telemetry -. blocked .-> public
  models -. blocked .-> public
  data -. blocked .-> public
  ip -. blocked .-> public
  neurona -. blocked .-> public

  classDef public fill:#edf7ed,stroke:#3a7d3a,color:#1f3d1f;
  classDef private fill:#fff7ed,stroke:#c2410c,color:#431407;
  classDef sealed fill:#fff1f2,stroke:#be123c,stroke-width:2px,color:#5f0715;
```

## Interpretation Notes

- Public report structure is allowed.
- Private evidence and sealed artifacts are blocked from public report repositories.
- Mixed reports require review and redaction before publication.

## Boundary Notes

- Donor data, student data, school private data, volunteer data, customer data, private operations, private telemetry, model weights, dataset files, sealed IP, and security-sensitive NEURONA operational details are forbidden.

## Follow-Up Actions

- Re-run validation after adding report types.
- Require human review before adding real reports.
