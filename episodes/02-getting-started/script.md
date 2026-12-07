# 02 — Getting Started

Status: script and demo prepared; build/run and rehearsal pending.

## 1. Episode brief

- Objective: execute a first typed query against SQLite without installing a server.
- Audience: C#/.NET developers familiar with basic SQL.
- Target duration: 4:30, adjustable to 3–5 minutes.
- Narration: English working draft; maintainer approval pending.
- SDK: .NET 11; Nextorm and nextorm.sqlite 1.1.3 (released 2026-12-03).
- Demo: [Demo/Program.cs](Demo/Program.cs), [Demo/Demo.csproj](Demo/Demo.csproj).
- Reference: [Quickstart at v1.1.3](https://github.com/AlexeyShirshov/nextorm/blob/v1.1.3/docs/ru/getting-started/02-quickstart.md), [batch SQL preview](https://github.com/AlexeyShirshov/nextorm/blob/v1.1.3/docs/guide/25-sql-batch.md).

## 2. Recording preparation

Use a fresh scratch console project for installation shots, and the committed Demo for the implementation and execution shots. Restore and build the Demo first. Use OBS Code/Execution/Intro/Outro scenes, 1080p30, large readable editor and terminal fonts. Do not capture private notifications, API keys, package credentials or unrelated windows. No database server, Docker, Podman or AdventureWorks is required for this episode.

Setup commands for the scratch project:

```shell
dotnet new console -n Demo -f net11.0
cd Demo
dotnet add package nextorm --version 1.1.3
dotnet add package nextorm.sqlite --version 1.1.3
```

From the repository root, preflight the completed demo:

```shell
dotnet build episodes/02-getting-started/Demo -c Debug
dotnet run --project episodes/02-getting-started/Demo --no-build
dotnet run --project episodes/02-getting-started/Demo --no-build -- --sql
```

## 3. Recording script

Record each row as a separate take. English narration below is verbatim draft, not a final timed transcript.

| Time | Scene | Narration | Screen actions | Editing notes |
|---|---|---|---|---|
| 00:00–00:20 | Intro → Execution | In this episode, we will run our first strongly typed SQL query with Nextorm. We will use a small SQLite database that lives entirely in memory. There is no database server to install or configure. By the end, we will have a working console application. | Show the title Getting Started, then briefly show the three expected output lines, labeled preview. | Short title, no music. |
| 00:20–00:55 | Code / terminal | Start with a .NET eleven console application. Nextorm is distributed as a core NuGet package and separate database provider packages. For this example, install nextorm and nextorm dot sqlite. We will use version one point one point three in both references so that the example is reproducible. You can also clone the completed project from the course repository. | In a temporary empty working directory show dotnet new console -n Demo -f net11.0, cd Demo, and the two pinned package install commands. Cut restore waiting. Switch to the prepared course project. | Do not overwrite the committed Demo directory. Make the package commands readable. |
| 00:55–01:30 | Code | First, we create a SQLite data context. The connection string uses an in-memory database, so each run starts with a fresh database. The data context builder is where we can configure Nextorm. Here, we enable multiline batch SQL to make the generated statements easier to read later. | Open Program.cs; highlight the SqliteDataContext constructor and DataContextBuilder. Show the two small seed arrays. | Keep both constructor lines visible. |
| 01:30–02:10 | Code | Next, we describe the shape of the data. In this example, the entities are interfaces. The SQL table attribute identifies the table; the column attributes map C sharp property names to actual database columns. The key attribute marks the primary key. We do not need to instantiate these interfaces. Nextorm uses the mapping when it builds SQL. | Scroll to IOrder and ICustomer at the bottom of Program.cs. Highlight SqlTable, Key, Column and the Id and Status properties. | Avoid showing the entire file in tiny font. |
| 02:10–02:55 | Code | We need a little test data before we can query it. The batch builder lets us create tables, insert the sample customers and orders, and read the results in one ordered operation. Raw supplies the two fixed create table statements. Insert uses our mapped types and the seed arrays. You can use an existing database instead; this setup is only for a self-contained example. We will cover batching and inserts in dedicated episodes. | Show the Raw calls, then the Insert calls. Briefly show the arrays again. Do not type the entire SQL or data fixture live. | Use two takes and a cut between DDL and inserts. |
| 02:55–03:30 | Code | Here is the actual query. From selects the mapped orders table. Order by sorts the rows by the order identifier. Select defines the result shape: just the identifier and status. Nextorm translates the query into SQL and reads the returned values into an anonymous C sharp type. To list async executes the batch and collects the rows. | Highlight Query(db => db.From<IOrder>()...), OrderBy, Select, then batch.ToListAsync(). | Hold on the query for several seconds. |
| 03:30–04:10 | Execution | Run the application. We get three orders, in the expected order, with two paid and one pending. Now run it again with the SQL option. This calls To SQL to render the batch before executing it. Look at the final select statement. It reads only the two columns that we requested, even though the table and mapping contain more columns. | Run dotnet run --no-build. Then dotnet run --no-build -- --sql. Scroll to the actual SELECT and the output; highlight the two selected columns. Explain the option belongs to this demo. | Cut startup pauses. SQL is a preview, not a database trace; show actual output from the executable. |
| 04:10–04:30 | Outro | That is your first Nextorm query: install the provider, describe the data, build a typed query, and execute it. The complete example and the documentation are linked below. In the next episode, we will see how to query a table without declaring an entity at all. | Show final query and short repository link; next episode title Queries Without Entities. | End card 2–3 seconds. |

## 4. Code references

- Context and seed data: beginning of Program.cs.
- Mappings: IOrder and ICustomer at the end of Program.cs.
- Setup: CreateBatchBuilder, Raw, Insert.
- Core query: Query(db => db.From<IOrder>()...), OrderBy, Select.
- Execution: optional --sql preview using batch.ToSql(), then batch.ToListAsync() and foreach.

## 5. Expected results (verification pending)

The tagged documentation gives the SELECT shape:

```sql
select id, status
 from orders
 order by id
```

The --sql flag renders the full batch before execution; it is an application option, not a Nextorm CLI. The exact SQL text and runtime output must be captured from the demo on the pinned version before recording.

```text
Order 1: Paid
Order 2: Pending
Order 3: Paid
```

The example intentionally follows the original Quickstart, whose DDL does not include the foreign-key constraint present in the optional shared SQL fixture. No claims about FK enforcement, server-side preparation, performance or transaction atomicity are made.

## 6. Editing and narration

Record screen first, then voice. [narration.en.txt](narration.en.txt) contains the text in order for recording or TTS. Use the storyboard to match clips to the audio; adjust timestamps after a timed reading. Pronunciation: Nextorm, SQLite (S-Q-Lite), NuGet, C sharp, dot net. Export MP4 H.264 at 1080p30. Create captions from the final audio, then review technical terms.

## 7. Publication

Use [youtube.md](youtube.md) and [PUBLISHING.md](../../PUBLISHING.md). Chapters are provisional until editing is complete.

## 8. Acceptance

- [x] Release and tagged documentation identified.
- [x] Narration draft, storyboard and Demo source prepared.
- [ ] NuGet restore, build and run confirmed.
- [ ] Both executions reproduce expected output; generated SELECT captured.
- [ ] Narration language approved and timing rehearsed.
- [ ] OBS profile, recording, voice and editing tested.
- [ ] Final video, captions and thumbnail checked.
- [ ] Unlisted review and public release; URL added to index.
