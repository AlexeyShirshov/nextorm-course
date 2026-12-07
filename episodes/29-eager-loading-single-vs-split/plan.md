# 29 — Eager Loading: Single vs Split Query

Status: planned. Target duration: 4:30 (3–5 minutes acceptable).

## Learning outcome

Compare LoadWith SplitQuery and SingleQuery on the same bounded parent/child graph and choose a strategy based on observable trade-offs.

## Database and models

AdventureWorks: a deterministic subset of Sales.SalesOrderHeader with Sales.SalesOrderDetail children. Use the same keys, model and order in both runs.

Use the [shared database guide](../../shared/Database/README.md) and read-only [verification SQL](../../shared/Database/adventureworks/verify.sql). Do not modify the shared AdventureWorks database.

## Storyboard

| Time | Screen and narration intent |
|---|---|
| 00:00–00:20 | State the task: retrieve orders and their items without a query per order. |
| 00:20–00:50 | Draw the two strategies: a flat join vs a parent query plus batched child queries. |
| 00:50–02:10 | Run LoadWith in explicit SplitQuery mode; log the parent statement and the child statement(s). |
| 02:10–03:10 | Run the same graph with EagerLoadMode.SingleQuery; log the joined statement and show the result. |
| 03:10–04:10 | Compare command counts and graph contents. Explain row multiplication, batching and provider/shape limitations; no universal speed winner. |
| 04:10–04:30 | Explain the default split behavior and when to choose a single round trip; mention JoinInto as an explicit single-query alternative. |

## References

- [Official Nextorm documentation: eager-loading](https://github.com/AlexeyShirshov/nextorm/blob/main/docs/ru/relationships/eager-loading.md)
- [Official Nextorm documentation: eager-loading-per-parent-paging](https://github.com/AlexeyShirshov/nextorm/blob/main/docs/ru/relationships/eager-loading-per-parent-paging.md)
- [Official Nextorm documentation: relationships](https://github.com/AlexeyShirshov/nextorm/blob/main/docs/ru/relationships/relationships.md)

## Preparation and acceptance

- [ ] Pin a released Nextorm package version and document provider prerequisites.
- [ ] Create a reproducible Demo project with explicit mappings, build and run it.
- [ ] Capture actual SQL command counts using logging/interception; split mode may execute more than two statements for larger key sets.
- [ ] Compare normalized parent and child keys between the two results, not just row counts.
- [ ] Keep all loaders in one compatible mode; avoid unsupported child shapes. No timing claims without a reproducible measurement.
- [ ] Write the verbatim narration and screen actions using the [script template](../../templates/episode-script.md); time a rehearsal.
- [ ] Record and edit; verify code, subtitles, duration and audio.
- [ ] Prepare youtube.md, upload unlisted for review, then publish and update the episode index.
