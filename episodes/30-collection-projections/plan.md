# 30 — Collection Projections

Status: planned. Target duration: 4:30 (3–5 minutes acceptable).

## Learning outcome

Return a parent DTO or anonymous result containing an explicitly mapped child collection without exposing the full parent entity.

## Database and models

AdventureWorks: Sales.SalesOrderHeader and Sales.SalesOrderDetail, using the declared one-to-many relationship from episode 29.

Use the [shared database guide](../../shared/Database/README.md) and read-only [verification SQL](../../shared/Database/adventureworks/verify.sql). Do not modify the shared AdventureWorks database.

## Storyboard

| Time | Screen and narration intent |
|---|---|
| 00:00–00:20 | Show the desired API/report result: order ID with a nested collection of items. |
| 00:20–00:50 | Contrast populating an entity navigation with projecting a result that contains a collection. |
| 00:50–02:10 | Use a direct collection slot in Select, e.g. new { o.SalesOrderID, o.Items }, with the declared relationship. |
| 02:10–03:10 | If supported by the pinned release, use AsEntityBuilder<OrderDetail>() to filter/order/project a child collection per parent; show its result shape. |
| 03:10–04:10 | Execute and compare nested results and actual SQL. Explain that v1 loads entities first, then applies adapter/projection operations in memory. |
| 04:10–04:30 | Summarize where collection slots help; distinguish them from SQL-side scalar projection and pushdown. |

## References

- [Official Nextorm documentation: collection-projection](https://github.com/AlexeyShirshov/nextorm/blob/main/docs/ru/relationships/collection-projection.md)
- [Official Nextorm documentation: eager-loading](https://github.com/AlexeyShirshov/nextorm/blob/main/docs/ru/relationships/eager-loading.md)
- [Official Nextorm documentation: relationships](https://github.com/AlexeyShirshov/nextorm/blob/main/docs/ru/relationships/relationships.md)

## Preparation and acceptance

- [ ] Pin a released Nextorm package version and document provider prerequisites.
- [ ] Create a reproducible Demo project with explicit mappings, build and run it.
- [ ] Verify the final result type and nested child IDs against reference SQL; use deterministic ordering.
- [ ] Check direct/adapter slot availability and supported terminals for the released version.
- [ ] Explicitly state client-side adapter/projection behavior and lack of v1 SQL column pruning; avoid claiming SQL-side filter/limit pushdown.
- [ ] Write the verbatim narration and screen actions using the [script template](../../templates/episode-script.md); time a rehearsal.
- [ ] Record and edit; verify code, subtitles, duration and audio.
- [ ] Prepare youtube.md, upload unlisted for review, then publish and update the episode index.
