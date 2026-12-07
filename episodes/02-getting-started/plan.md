# 02 — Getting Started

Status: simplified script and demo prepared (technical pilot); build/run and rehearsal pending. Target duration: 4:00 (3–5 minutes acceptable).

## Learning outcome

Run one typed SELECT on an already initialized SQLite database without a database server. Use a mapped class, not an interface. Hide fixture setup; reserve DML, batches, raw SQL, and logging for other episodes.

## Storyboard

| Time | Screen and narration intent |
|---|---|
| 00:00–00:20 | Show title, then a short preview of the query. No fixture implementation on screen. |
| 00:20–00:55 | Show Demo.csproj and the two package references. Optionally show the install commands as a short terminal clip; no long restore or project creation. |
| 00:55–01:20 | In Program.cs highlight DemoDatabase.Open and SqliteDataContext. Do not open the fixture code. |
| 01:20–02:05 | Open Order.cs. Highlight the three properties and table/column mapping. Keep class definition visible. |
| 02:05–03:05 | Return to Program.cs. Reveal or highlight From, OrderBy, Select, ToListAsync in sequence. Show the equivalent SQL as a reference only, if useful. |
| 03:05–03:35 | Run dotnet run --no-build. Show three expected lines; no other output. |
| 03:35–04:00 | Show final query and repository link. End card 2–3 seconds. |

## Production materials

- [Recording script](script.md)
- [English narration](narration.en.txt)
- [Demo project](Demo/)
- [YouTube metadata draft](youtube.md)

## Reference

- [Official Nextorm documentation](https://github.com/AlexeyShirshov/nextorm/blob/v1.1.3/docs/ru/guide/02-projections.md)

## Preparation and acceptance

- [x] Pin Nextorm 1.1.3 and .NET 11; no server required.
- [ ] Create a reproducible Demo project with synthetic data; build and run it.
- [ ] Verify the actual output against the shared fixture; label any shown SQL as equivalent SQL, not a captured trace.
- [ ] Write and review narration script; adjust timing after recording.
- [ ] Record and edit; check legibility, audio, subtitles and duration.
- [ ] Prepare youtube.md with title, description, links and final chapter timestamps.
- [ ] Publish unlisted for review, then public; record URL in episode index.
