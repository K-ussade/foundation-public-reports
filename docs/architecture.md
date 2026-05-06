# Architecture

## Purpose

This repository separates public report structure from private evidence, private Foundation operations, and human publication authority.

## Layers

| Layer | Role | Public status |
| --- | --- | --- |
| Standards | Defines report requirements and review gates. | Public-safe |
| Templates | Provides reusable report and release-note structure. | Public-safe |
| Synthetic examples | Demonstrates report patterns without real Foundation facts. | Synthetic / Not released |
| Roadmap links | May summarize reviewed public roadmap status. | Public-safe after review |
| Human review | Approves real report publication and status changes. | Decision outside this repo |
| Private evidence | Holds source records, private operations, telemetry, and sensitive review material. | Not public |

## Report Dependency Rule

Reports may link to public roadmap entries, model cards, dataset cards, Spaces, and safety notes only when those artifacts exist and their status is reviewed.

## Non-Report Rule

Files in `examples/` are not real Foundation reports. Templates do not establish that reporting activity, model releases, dataset releases, Space releases, deployments, services, grants, outcomes, or impact occurred.
