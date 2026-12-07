# 02 — Getting Started

Status: CSV-first script and demo prepared (technical pilot); build/run and rehearsal pending. Target duration: 3:50 (3–5 minutes acceptable).

## Learning outcome

Query a hand-written CSV using Nextorm's file provider (`UseCsv`), a plain C# row class and a short typed query. Introduce filtering, sorting and materialization, followed by printing each order as a separate JSON object without any database setup or mapping attributes. Relational SQL generation, providers, DML and advanced features belong in subsequent episodes.

## Storyboard

| Time | Screen and narration intent |
|---|---|
| 00:00–00:20 | Show title and the CSV file. |
| 00:20–00:45 | Show the single nextorm.file PackageReference in Demo.csproj; optionally show dotnet add package nextorm.file --version 1.1.4 in a scratch project. |
| 00:45–01:20 | Open orders.csv and type or reveal the header and three rows. Save it. Do not show any SQL or fixture code. |
| 01:20–01:50 | Open Order.cs and show all three properties. Explain the implicit public parameterless constructor. |
| 01:50–02:40 | Show Program.cs. Highlight DataContextBuilder, UseCsv, CreateDataContext, From, Where, OrderBy and ToList in order. Show the foreach loop and Console.WriteLine(JsonSerializer.Serialize(order)). Keep the final query visible. |
| 02:40–03:05 | Run dotnet run --project episodes/02-getting-started/Demo from the repository root, or dotnet run from Demo. Show two JSON objects, one per line, for orders 1 and 3. |
| 03:05–03:35 | Append 4,Paid,1800 to the source orders.csv and save. Run the same command with build enabled. Show three JSON objects, one per line, for orders 1, 3 and 4. After recording, remove the extra row and rerun to restore the baseline. |
| 03:35–03:50 | Show final query and repository link. |

## Production materials

- [Recording script](script.md)
- [English narration](narration.en.txt)
- [CSV demo](Demo/)
- [Optional SQLite follow-on example](SqliteDemo/)
- [YouTube metadata draft](youtube.md)

## Reference

- [Official file provider documentation at v1.1.4](https://github.com/AlexeyShirshov/nextorm/blob/v1.1.4/docs/guide/39-file-queries.md)

## Preparation and acceptance

- [x] Pin nextorm.file 1.1.4 and .NET 11; no database server required.
- [ ] Build and run the revised demo and verify the baseline and edited CSV outputs.
- [ ] Review narration and rehearse.
- [ ] Record and edit; check phone legibility, audio, subtitles and duration.
- [ ] Finalize YouTube metadata.
- [ ] Publish unlisted for review, then public; record URL in episode index.
