# 02 — Getting Started

Status: revised minimal pilot; local build/run and rehearsal pending.

## Objective

Execute one strongly typed SELECT against an already prepared SQLite database. Do not teach schema creation, raw SQL execution, inserts, batching, interface mapping, SQL logging, caching or other advanced features in this episode.

- Audience: .NET developers familiar with SQL.
- Target duration: ~4 minutes (3–5 minutes).
- SDK: .NET 11; Nextorm / nextorm.sqlite 1.1.3.
- Narration: English working draft; approval and timed rehearsal pending.
- Demo: [Program.cs](Demo/Program.cs), [Order.cs](Demo/Order.cs).
- Database: [shared SQLite fixture](../../shared/Database/sqlite/quickstart.sql), initialized automatically by [DemoDatabase.cs](Demo/DemoDatabase.cs). The helper is deliberately outside the code shown in the episode.
- References: [SQLite provider](https://github.com/AlexeyShirshov/nextorm/blob/v1.1.3/docs/ru/connecting-providers/sqlite.md), [Entities and metadata](https://github.com/AlexeyShirshov/nextorm/blob/v1.1.3/docs/ru/getting-started/03-entities-and-metadata.md), [Projections](https://github.com/AlexeyShirshov/nextorm/blob/v1.1.3/docs/ru/guide/02-projections.md).

## Preparation

Clone the course repository and open the prepared demo in Passenger. Build before recording. Use large fonts and hide Explorer and terminal for the code shots. Do not open DemoDatabase.cs or the fixture SQL during the recording. The example uses an existing open connection; the helper keeps its in-memory database alive for the lifetime of the connection. No Docker or Podman.

From the repository root:

```shell
dotnet build episodes/02-getting-started/Demo -c Debug
dotnet run --project episodes/02-getting-started/Demo --no-build
```

If showing package installation, use a separate scratch project:

```shell
dotnet new console -n Demo -f net11.0
cd Demo
dotnet add package nextorm --version 1.1.3
dotnet add package nextorm.sqlite --version 1.1.3
```

Switch back to the complete course demo for the actual execution; the scratch project has no fixture or model yet.

## Recording script

| Time | Scene | Narration (verbatim draft) | Screen actions |
|---|---|---|---|
| 00:00–00:20 | Intro / Code | In this episode, we will execute our first query using Nextorm. We already have a small SQLite database with three orders. Our task is simple: retrieve the order identifier and status. No database server is required. | Show title, then a short preview of the query. No fixture implementation on screen. |
| 00:20–00:55 | Execution / Code | We use a .NET eleven console application and two NuGet packages: nextorm and nextorm dot sqlite. The first is the query engine. The second connects it to SQLite. Both references are pinned to version one point one point three in this course. The complete project, including sample data, is available in the repository. | Show Demo.csproj and the two package references. Optionally show the install commands as a short terminal clip; no long restore or project creation. |
| 00:55–01:20 | Code | For this example, the course provides an already initialized SQLite connection. That helper only creates the sample data. We pass the connection to a SQLite data context, which is the entry point for our Nextorm queries. | In Program.cs highlight DemoDatabase.Open and SqliteDataContext. Do not open the fixture code. |
| 01:20–02:05 | Code | Now look at the order model. It is an ordinary C sharp class. The SQL table attribute identifies the table. The column attributes connect each property to a database column. We have an identifier, a status, and a total in cents. We only need the identifier and status in this query. | Open Order.cs. Highlight the three properties and table/column mapping. Keep class definition visible. |
| 02:05–03:05 | Code | The query begins with From of Order. This tells Nextorm which mapped table to use. Order by sorts the rows by their identifier. Select defines the result shape. Here, we request two properties, not the whole order. To list async executes the query and returns the rows as a list of anonymous objects. Nextorm takes care of SQL generation and reading the result. Notice how the method chain describes the same operations we would normally write in a select statement. | Return to Program.cs. Reveal or highlight From, OrderBy, Select, ToListAsync in sequence. Show the equivalent SQL as a reference only, if useful. |
| 03:05–03:35 | Execution | Run the application. We get three orders. Their identifiers are sorted, and each row contains exactly the identifier and status that we requested. We can now use these results just like any other C sharp objects. | Run dotnet run --no-build. Show three expected lines; no other output. |
| 03:35–04:00 | Outro | That is the basic Nextorm workflow: connect to a database, describe the data, write a typed query, and execute it. The sample project is linked below. In later episodes, we will look at additional query operators, alternative mapping techniques, and more advanced features. | Show final query and repository link. End card 2–3 seconds. |

## Expected results

Equivalent SQL (illustrative, not a captured generated statement):

```sql
select id, status
from orders
order by id
```

Expected console output:

```text
Order 1: Paid
Order 2: Pending
Order 3: Paid
```

The previous batch-based demo is superseded. No SQL preview option in this minimal version; real SQL logging is covered separately in episode 20. The mapping class intentionally describes only columns used in the example, not the full relational schema. Validate the actual build, output and fixture before recording.

## Editing and publishing

Record the editor and terminal as separate, readable takes. Prefer full-height code and full-height output rather than a split view. Hold the final query on screen. Record the English narration from [narration.en.txt](narration.en.txt) separately. Adjust timestamps after rehearsal and generate captions from the final audio. Use [youtube.md](youtube.md) and [PUBLISHING.md](../../PUBLISHING.md).

## Acceptance

- [x] Simplified scope; one class, one SELECT, one terminal.
- [x] Separate reusable sample data setup and source code prepared.
- [ ] Verify NuGet restore, build, and the three expected output lines locally.
- [ ] Approve narration and rehearse timing.
- [ ] Check font legibility and playback on a phone.
- [ ] Finalize captions, thumbnail and chapter timestamps.
- [ ] Review unlisted upload before publishing.
