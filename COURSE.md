# Course syllabus

**Nextorm by Example — One feature. Five minutes.**

Audience: .NET developers familiar with SQL and C#. Goal: demonstrate Nextorm features through runnable, narrowly scoped examples. First season: 30 episodes, 3–5 minutes each (~120 minutes). Episodes are individually useful but organized in learning order.

## A. Getting started

| Episode | Learning outcome |
|---|---|
| [01 — Meet Nextorm](episodes/01-meet-nextorm/plan.md) | Explain the role of a typed SQL builder and row mapper |
| [02 — Getting Started](episodes/02-getting-started/plan.md) | Query a hand-written CSV with the file provider and no database |
| [03 — Queries Without Entities](episodes/03-queries-without-entities/plan.md) | Read an existing table without declaring an entity |
| [04 — Entity Mapping](episodes/04-entity-mapping/plan.md) | Map existing tables to CLR types |
| [05 — Projections](episodes/05-projections/plan.md) | Fetch exactly the columns needed |

## B. Query composition

| Episode | Learning outcome |
|---|---|
| [06 — Dynamic Queries](episodes/06-dynamic-queries/plan.md) | Compose optional search filters |
| [07 — Joins](episodes/07-joins/plan.md) | Retrieve customer information with orders |
| [08 — Grouping & Aggregation](episodes/08-grouping-aggregation/plan.md) | Build a sales summary |
| [09 — Sorting & Pagination](episodes/09-sorting-pagination/plan.md) | Return deterministic pages |
| [10 — Subqueries & CTE](episodes/10-subqueries-cte/plan.md) | Reuse an intermediate query |
| [11 — Window Functions](episodes/11-window-functions/plan.md) | Rank orders without collapsing rows |

## C. Data modification

| Episode | Learning outcome |
|---|---|
| [12 — Data Modification](episodes/12-data-modification/plan.md) | Perform explicit changes |
| [13 — SQL Batching](episodes/13-sql-batching/plan.md) | Execute related commands together |
| [14 — Transactions](episodes/14-transactions/plan.md) | Keep related writes atomic |

## D. Performance

| Episode | Learning outcome |
|---|---|
| [15 — Query Plan Cache](episodes/15-query-plan-cache/plan.md) | Explain implicit plan reuse |
| [16 — Prepared Queries](episodes/16-prepared-queries/plan.md) | Reuse explicitly prepared commands |
| [17 — Streaming Results](episodes/17-streaming-results/plan.md) | Process rows without buffering the complete list |
| [18 — Zero Materialization](episodes/18-zero-materialization/plan.md) | Export rows without constructing result objects per row |

## E. Application and infrastructure

| Episode | Learning outcome |
|---|---|
| [19 — Application Integration](episodes/19-application-integration/plan.md) | Use Nextorm in a .NET application |
| [20 — Logging & Interceptors](episodes/20-logging-interceptors/plan.md) | Observe query execution |
| [21 — NativeAOT](episodes/21-nativeaot/plan.md) | Publish a native executable |

## F. Specialized features

| Episode | Learning outcome |
|---|---|
| [22 — Vector Search](episodes/22-vector-search/plan.md) | Store vectors and retrieve nearest documents |
| [23 — Bulk Operations](episodes/23-bulk-operations/plan.md) | Insert many rows efficiently |
| [24 — Sharding](episodes/24-sharding/plan.md) | Route data across multiple partitions |
| [25 — Extending Nextorm](episodes/25-extending-nextorm/plan.md) | Extend behavior without modifying the core |

## G. Relationships and related data

| Episode | Learning outcome |
|---|---|
| [26 — One-to-Many & Many-to-One](episodes/26-one-to-many-many-to-one/plan.md) | Declare and load customer/order relationships |
| [27 — One-to-One](episodes/27-one-to-one/plan.md) | Load optional references via HasOneToOne |
| [28 — Many-to-Many](episodes/28-many-to-many/plan.md) | Map and load a junction-backed collection |
| [29 — Eager Loading: Single vs Split Query](episodes/29-eager-loading-single-vs-split/plan.md) | Compare single-query and batched split-query loading |
| [30 — Collection Projections](episodes/30-collection-projections/plan.md) | Project nested collections into result objects |

Episode IDs are stable; module G is numbered 26–30 to preserve existing links. After completing basic queries (01–11), watch this module before advanced application integration or performance topics. The playlist can follow this learning order independently of the episode IDs.

## Shared conventions

Use [AdventureWorks 2022](shared/Database/README.md) from the existing Nextorm examples as the main relational dataset for read-only queries, relationships and realistic workloads. Start episode 02 with a hand-written CSV and the `nextorm.file` provider and standard `DataContextBuilder.UseCsv` API (no database or SQL generation). Retain the SQLite in-memory example as optional relational follow-on material and for isolated write demos. Reuse Aviasales (PostgreSQL) and Hits (ClickHouse) for provider-specific examples as appropriate; vector search and sharding may need dedicated fixtures. Do not mutate the shared AdventureWorks example volume. Each episode selects its provider explicitly. All C# demo and supporting host projects target .NET 11 (`net11.0`). Pin a released NuGet version in each demo. Show execution output and important limits; show real generated SQL when the selected provider generates SQL. Never present unverified benchmark numbers or unsupported APIs. Production plans, scripts and original narration are in Russian. Keep source code and API identifiers in English; use language-neutral or English on-screen titles for a shared video. Prepare the English dub from the final Russian recording and localize publication metadata for both languages. Existing outlines will be translated as episodes are prepared.

## Release order

Produce episode 02 first as a technical pilot, then episode 01 and the remaining modules. Publish only validated examples and edited videos. Follow [production](PRODUCTION.md) and [publishing](PUBLISHING.md) guides.
