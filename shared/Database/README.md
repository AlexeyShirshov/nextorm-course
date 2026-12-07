# Course databases

## Decision

AdventureWorks 2022 is the main dataset for realistic relational reads and relationship examples. It is already used by the [Nextorm sample project](https://github.com/AlexeyShirshov/nextorm/tree/c724f1fb1b53d83399d8d395c77078bf7aa7c4d1/examples/nextorm.examples.mssql.adventureworks). Reuse its official dataset, provisioning and mappings; do not create a second full sales schema.

Episode 02 uses a hand-written CSV with the `nextorm.file` provider (`DataContextBuilder.UseCsv`). SQLite in memory remains available for the first relational query and isolated write demos. Aviasales (PostgreSQL) and Hits (ClickHouse) are available through the existing upstream examples for provider-specific topics. Dedicated vector/sharding fixtures are still to be designed.

## Relationship map

```mermaid
erDiagram
    CUSTOMER ||--o{ SALES_ORDER_HEADER : places
    SALES_ORDER_HEADER ||--|{ SALES_ORDER_DETAIL : contains
    PRODUCT ||--o{ SALES_ORDER_DETAIL : referenced_by
    CUSTOMER {
        int CustomerID PK
        string AccountNumber
    }
    SALES_ORDER_HEADER {
        int SalesOrderID PK
        int CustomerID FK
        datetime OrderDate
    }
    SALES_ORDER_DETAIL {
        int SalesOrderID PK, FK
        int SalesOrderDetailID PK
        int ProductID
        int SpecialOfferID
        smallint OrderQty
        decimal UnitPrice
    }
    PRODUCT {
        int ProductID PK
        string Name
        decimal ListPrice
    }
```

Actual tables are Sales.Customer, Sales.SalesOrderHeader, Sales.SalesOrderDetail and Production.Product. The logical M:N relation is order ↔ product through order detail; the real AdventureWorks schema relates detail to SpecialOfferProduct using SpecialOfferID and ProductID. The logical join to Production.Product uses ProductID. SalesOrderDetail has a composite primary key (SalesOrderID, SalesOrderDetailID) rather than (SalesOrderID, ProductID). An order can contain more than one line for the same product; do not assume uniqueness of the order/product pair. The junction also stores quantity, price and discount.

For a dedicated M:N demo define a writable product collection on an order model and explicitly register HasManyThrough<Product, OrderDetail, int, int> with the principal and junction key selectors. The [relationship guide](https://github.com/AlexeyShirshov/nextorm/blob/c724f1fb1b53d83399d8d395c77078bf7aa7c4d1/docs/ru/relationships/relationships.md#many-to-many-через-junction) documents HasManyThrough and JoinInto. Verify single-query LoadWith support and duplicate semantics against the selected released version before recording. Use normal joins when junction payload is part of the output.

## Relationship module datasets

| Episode | Relationship / dataset |
|---|---|
| 26 | Customer → SalesOrderHeader (1:N), reverse order → customer (N:1) |
| 27 | Person.Person → HumanResources.Employee (optional 1:1 via BusinessEntityID; verify FK and PK in the local database) |
| 28 | SalesOrderHeader ↔ Product via SalesOrderDetail (M:N) |
| 29 | SalesOrderHeader → SalesOrderDetail (1:N, split vs single-query) |
| 30 | SalesOrderHeader → SalesOrderDetail (collection slots in a projection) |

The generated upstream example includes Person but not Employee. The episode 27 demo needs a minimal Employee mapping with BusinessEntityID and a display field such as JobTitle. Use read-only verification queries to select real keys and establish expected results. If the optional one-to-one example is unavailable in the installed dataset, use a small isolated SQLite fixture with a unique FK and document the substitution.

## AdventureWorks: reuse an existing server (preferred)

If the sample database is already accessible, use the same connection string. In PowerShell:

```powershell
$env:ADVENTUREWORKS_CONNECTION = '<your local demo connection string>'
```

In Bash:

```bash
read -rs -p 'AdventureWorks connection string: ' ADVENTUREWORKS_CONNECTION
echo
export ADVENTUREWORKS_CONNECTION
```

Use a local demo instance only. Never commit or record the connection string. Run [verify.sql](adventureworks/verify.sql) against AdventureWorks using an SQL client before recording. The example's existing generated mappings are [here](https://github.com/AlexeyShirshov/nextorm/blob/c724f1fb1b53d83399d8d395c77078bf7aa7c4d1/examples/nextorm.examples.mssql.adventureworks/Generated/AdventureWorksRepositoryContext.g.cs).

## AdventureWorks: provision through the existing example

The upstream example restores AdventureWorks2022.bak via Testcontainers and caches it in the named volume nextorm-examples-adventureworks-data. It downloads the official backup once. The upstream example disposes its container when it exits, so it is not itself a permanent database service. To run independent course demos against the same live container, use [the course database host](adventureworks/README.md), which contains a pinned copy of the upstream DemoDatabase.cs and its MIT license. The host can be built without a separate Nextorm checkout.

Avoid concurrent access to the named volume from multiple SQL Server containers. Do not set NEXTORM_EXAMPLES_RELOAD=true unless you intentionally want to delete that upstream example volume. Use a disposable SQLite database or a separate disposable server/database for INSERT/UPDATE/DELETE/transactions. The shared AdventureWorks dataset is read-only by course convention.

## SQLite Quickstart

[quickstart.sql](sqlite/quickstart.sql) contains the same two customers and three orders as the [official Nextorm quickstart](https://github.com/AlexeyShirshov/nextorm/blob/c724f1fb1b53d83399d8d395c77078bf7aa7c4d1/docs/ru/getting-started/02-quickstart.md). Each demo should initialize a fresh SQLite in-memory database, keep its connection alive throughout the example, and dispose it after execution. Enable foreign keys for isolated write demos. The optional [SQLite follow-on demo](../../episodes/02-getting-started/SqliteDemo/) embeds quickstart.sql and initializes a caller-owned connection before its first SELECT. The pilot itself uses [orders.csv](../../episodes/02-getting-started/Demo/orders.csv) directly through the file provider and requires no database.

## Provider-specific examples

- [Aviasales](https://github.com/AlexeyShirshov/nextorm/tree/c724f1fb1b53d83399d8d395c77078bf7aa7c4d1/examples/nextorm.examples.postgres.aviasales) — PostgreSQL Pro bookings dataset, analytical SQL and window functions.
- [Hits](https://github.com/AlexeyShirshov/nextorm/tree/c724f1fb1b53d83399d8d395c77078bf7aa7c4d1/examples/nextorm.examples.clickhouse.analytics) — ClickHouse analytics.
- [OpenCode report](https://github.com/AlexeyShirshov/nextorm/tree/c724f1fb1b53d83399d8d395c77078bf7aa7c4d1/examples/nextorm.examples.oc-report) — SQLite and NativeAOT reference.

No provider has been provisioned in the course repository yet. The course database host requires .NET 11 and NuGet restore to build. Running it requires an existing AdventureWorks connection or a Docker-compatible container runtime and access to the official backup (cached locally after download). No separate Nextorm source checkout is required.
