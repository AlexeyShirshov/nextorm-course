# 28 — Many-to-Many

Status: planned. Target duration: 4:30 (3–5 minutes acceptable).

## Learning outcome

Load an order’s products through an explicit junction using HasManyThrough and JoinInto.

## Database and models

AdventureWorks: Sales.SalesOrderHeader ↔ Sales.SalesOrderDetail ↔ Production.Product. Order detail carries SalesOrderID, SalesOrderDetailID, ProductID, quantity, price and discount.

Use the [shared database guide](../../shared/Database/README.md) and read-only [verification SQL](../../shared/Database/adventureworks/verify.sql). Do not modify the shared AdventureWorks database.

## Storyboard

| Time | Screen and narration intent |
|---|---|
| 00:00–00:20 | Show orders and products as many-to-many; display the junction on the relationship diagram. |
| 00:20–00:50 | Explain both logical joins and the composite junction primary key (SalesOrderID, SalesOrderDetailID); ProductID is the logical child key. |
| 00:50–02:10 | Declare Order.Products and map the explicit OrderDetail entity. Configure HasManyThrough with both principal keys and both junction FK selectors. |
| 02:10–03:10 | Use the documented JoinInto collection overload to load a small order subset; choose stable keys and retain deterministic output order. |
| 03:10–04:10 | Show generated SQL and product IDs; compare against junction rows. Explain repeated junction occurrences and when to query junction payload directly. |
| 04:10–04:30 | Recap explicit M:N metadata and reference the eager-loading episode. |

## References

- [Official Nextorm documentation: relationships](https://github.com/AlexeyShirshov/nextorm/blob/main/docs/ru/relationships/relationships.md)
- [Official Nextorm documentation: eager-loading](https://github.com/AlexeyShirshov/nextorm/blob/main/docs/ru/relationships/eager-loading.md)

## Preparation and acceptance

- [ ] Pin a released Nextorm package version and document provider prerequisites.
- [ ] Create a reproducible Demo project with explicit mappings, build and run it.
- [ ] Choose orders with multiple products and a product appearing in multiple orders using verify.sql.
- [ ] Validate product occurrences against the junction, not merely distinct product IDs; the documented JoinInto path preserves repeated links.
- [ ] Check exact HasManyThrough / JoinInto support against the released package, and use direct junction projection for quantity/price.
- [ ] Write the verbatim narration and screen actions using the [script template](../../templates/episode-script.md); time a rehearsal.
- [ ] Record and edit; verify code, subtitles, duration and audio.
- [ ] Prepare youtube.md, upload unlisted for review, then publish and update the episode index.
