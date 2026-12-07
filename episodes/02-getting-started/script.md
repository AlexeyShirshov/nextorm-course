# 02 — Getting Started

Status: revised CSV-first pilot; build/run and rehearsal pending.

## Objective

Execute a first typed query against a manually editable local CSV file using FileContext. Introduce the core query workflow without database setup, SQL, a provider package, mapping attributes, interfaces, inserts or batching.

- Audience: .NET developers.
- Target duration: 3:50 (3–5 minutes).
- SDK: .NET 11; Nextorm 1.1.3.
- Narration: English working draft; approval and timed rehearsal pending.
- Demo: [Demo/Program.cs](Demo/Program.cs), [Demo/Order.cs](Demo/Order.cs), [Demo/orders.csv](Demo/orders.csv).
- Reference: [FileContext documentation at v1.1.3](https://github.com/AlexeyShirshov/nextorm/blob/v1.1.3/docs/guide/30-streaming-data.md#query-a-local-csv-or-excel-file).
- The previous relational example is retained in [SqliteDemo](SqliteDemo/) as optional follow-on material, not part of this recording.

## Recording preparation

Use Passenger and OBS. Open the CSV, the model and Program.cs in separate full-height editor takes. Use large fonts; hide Explorer and terminal for code shots. Do not show SQL, database provisioning or the copy-to-output configuration unless needed to explain the file path.

From repository root:

```shell
dotnet run --project episodes/02-getting-started/Demo
```

For optional NuGet installation footage, use a separate scratch project:

```shell
dotnet new console -n Demo -f net11.0
cd Demo
dotnet add package nextorm --version 1.1.3
```

Use the complete course project for actual execution. Its project copies orders.csv to the output directory on build. Run with build enabled after changing the source CSV; do not use --no-build. No database or container required.

## Recording script

| Time | Scene | Narration (verbatim draft) | Screen actions |
|---|---|---|---|
| 00:00–00:20 | Intro / Code | Let's run our first Nextorm query without installing a database or even a database provider. We will use a small CSV file containing three orders. Our task is to find the paid orders, sort them by identifier, and display each order as a JSON object on a separate line. | Show title and the CSV file. |
| 00:20–00:45 | Code | We only need a .NET eleven console application and the nextorm NuGet package. This course uses version one point one point three, which introduced the file context. No SQLite package or database server is needed. | Show the single PackageReference in Demo.csproj; optionally show dotnet add package nextorm --version 1.1.3 in a scratch project. |
| 00:45–01:20 | Code | Here is our data. The first line contains the column names. The next three lines are just comma separated values. Two orders are paid, and one is pending. Notice that the order identifiers are not sorted. You can create this file yourself in any text editor. | Open orders.csv and type or reveal the header and three rows. Save it. Do not show any SQL or fixture code. |
| 01:20–01:50 | Code | To read the file, we describe a row with an ordinary C sharp class. Each column name matches the corresponding public property exactly. No mapping attributes are required. The numeric values are read as integers, and the status as a string. | Open Order.cs and show all three properties. Explain the implicit public parameterless constructor. |
| 01:50–02:40 | Code | File context dot CSV points Nextorm at the file. The project copies the file next to the executable, so we use that path. From of Order gives us a typed query. Where keeps only paid orders. Order by sorts them by identifier. To list reads the matching rows into a list. We use a simple foreach loop and the standard .NET JSON serializer to print each order as a separate JSON object. Nextorm reads the file directly; it does not generate SQL. | Show Program.cs. Highlight the file context, From, Where, OrderBy and ToList in order. Show the foreach loop and Console.WriteLine(JsonSerializer.Serialize(order)). Keep the final query visible. |
| 02:40–03:05 | Execution | Run the application. The output contains two JSON objects, one for order one and one for order three, including their status and total in cents. The pending order was excluded, and the results are sorted even though the source file is not. | Run dotnet run --project episodes/02-getting-started/Demo from the repository root, or dotnet run from Demo. Show two JSON objects, one per line, for orders 1 and 3. |
| 03:05–03:35 | Code / Execution | Let's add one more paid order to the CSV and run the same program again. The new order appears without any changes to the query. This is a read-only file context: we changed the source file ourselves, not through Nextorm. | Append 4,Paid,1800 to the source orders.csv and save. Run the same command with build enabled. Show three JSON objects, one per line, for orders 1, 3 and 4. After recording, remove the extra row and rerun to restore the baseline. |
| 03:35–03:50 | Outro | That is the basic pattern: describe the data, select a source, build a typed query, and execute it. In later episodes, we will move to relational databases and see how Nextorm translates queries into SQL. | Show final query and repository link. |

## Expected results

Initial CSV:

```csv
Id,Status,TotalCents
3,Paid,4250
2,Pending,1800
1,Paid,2550
```

Expected console output:

```text
{"Id":1,"Status":"Paid","TotalCents":2550}
{"Id":3,"Status":"Paid","TotalCents":4250}
```

Append `4,Paid,1800` to the source CSV and rerun with build enabled:

```text
{"Id":1,"Status":"Paid","TotalCents":2550}
{"Id":3,"Status":"Paid","TotalCents":4250}
{"Id":4,"Status":"Paid","TotalCents":1800}
```

Restore the three-row CSV after recording. The foreach loop serializes each object individually with the standard .NET JSON serializer after ToList(). The output is one JSON object per line, not an array. FileContext is read-only and evaluates file queries rather than generating SQL. Header names must exactly match public writable properties of the class; it has a public parameterless constructor. Do not imply support for database joins or writes on this context.

## Editing and publishing

Record short takes and the English narration from [narration.en.txt](narration.en.txt) separately. Keep CSV and code readable on a phone. Show the output without the IDE editor taking half the screen. Adjust timestamps after rehearsal; generate captions from the final audio. Use [youtube.md](youtube.md) and [PUBLISHING.md](../../PUBLISHING.md).

## Acceptance

- [x] One package, one CSV file, one plain CLR class, one typed query.
- [x] API verified against tagged documentation and upstream FileContext/FileQuery source.
- [ ] Local restore, build and run; verify both expected outputs and restore CSV baseline.
- [ ] Approve narration and rehearse timing.
- [ ] Check phone readability and playback.
- [ ] Finalize captions, thumbnail and chapter timestamps.
- [ ] Review unlisted upload before publishing.
