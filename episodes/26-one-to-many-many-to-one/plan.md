# 26 — One-to-Many & Many-to-One

Status: planned. Target duration: 4:30 (3–5 minutes acceptable).

## Learning outcome

Declare a relationship explicitly and load a customer’s orders or an order’s customer without manually assembling the object graph.

## Database and models

AdventureWorks: Sales.Customer (CustomerID) and Sales.SalesOrderHeader (SalesOrderID, CustomerID). Use a small, deterministically ordered subset of customers, including a customer without orders if present.

Use the [shared database guide](../../shared/Database/README.md) and read-only [verification SQL](../../shared/Database/adventureworks/verify.sql). Do not modify the shared AdventureWorks database.

## Storyboard

| Time | Screen and narration intent |
|---|---|
| 00:00–00:20 | Show the same customer repeated in a flat JOIN result; introduce the desired customer with an Orders collection. |
| 00:20–00:50 | Show CustomerID as the principal key and SalesOrderHeader.CustomerID as the foreign key. Explain that Nextorm does not infer navigation metadata. |
| 00:50–02:10 | Define a collection and reference in the minimal demo models. Register HasMany on Customer and HasOne on Order independently. Mention the attribute alternative without adding another demo. |
| 02:10–03:10 | Load Customer.Orders with JoinInto and a list terminal; show the separately declared reverse navigation Order.Customer using a supported loading overload. |
| 03:10–04:10 | Inspect the emitted SQL, compare flat rows with the grouped graph, and verify keys and empty collections. |
| 04:10–04:30 | Recap explicit mapping and contrast collection vs reference. Point to episode 29 for loading strategies. |

## References

- [Official Nextorm documentation: relationships](https://github.com/AlexeyShirshov/nextorm/blob/main/docs/ru/relationships/relationships.md)
- [Official Nextorm documentation: eager-loading](https://github.com/AlexeyShirshov/nextorm/blob/main/docs/ru/relationships/eager-loading.md)

## Preparation and acceptance

- [ ] Pin a released Nextorm package version and document provider prerequisites.
- [ ] Create a reproducible Demo project with explicit mappings, build and run it.
- [ ] Select known customer IDs with multiple orders and preferably zero orders; capture the exact expected counts with reference SQL.
- [ ] Verify both navigation declarations are independent and every loaded order/customer key matches.
- [ ] Check the selected NuGet version supports the exact reference-loading overload; no lazy-loading or convention inference claims.
- [ ] Write the verbatim narration and screen actions using the [script template](../../templates/episode-script.md); time a rehearsal.
- [ ] Record and edit; verify code, subtitles, duration and audio.
- [ ] Prepare youtube.md, upload unlisted for review, then publish and update the episode index.
