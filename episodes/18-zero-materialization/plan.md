# 18 — Zero Materialization

Status: planned. Target duration: 4:30 (3–5 minutes acceptable).

## Learning outcome

Export rows without constructing result objects per row.

## Storyboard

| Time | Screen and narration intent |
|---|---|
| 00:00–00:20 | State the problem: export rows without constructing result objects per row. |
| 00:20–00:50 | Compare DTO list plus serialization with WriteJsonAsync or WriteCsvAsync. Explain prerequisites and why this matters. |
| 00:50–03:10 | write to streams. Show only the relevant lines of code. |
| 03:10–04:10 | verify equivalent output and allocations. Execute the example and show actual output or SQL where relevant. |
| 04:10–04:30 | Summarize the learning outcome and point to the source example and documentation. |

## Reference

- [Official Nextorm documentation](https://github.com/AlexeyShirshov/nextorm/blob/main/docs/ru/guide/30-streaming-data.md)

## Preparation and acceptance

- [ ] Pin a released Nextorm package version and document provider prerequisites.
- [ ] Create a reproducible Demo project with synthetic data; build and run it.
- [ ] Verify actual SQL/output against the documentation and note limitations.
- [ ] Write and review narration script; adjust timing after recording.
- [ ] Record and edit; check legibility, audio, subtitles and duration.
- [ ] Prepare youtube.md with title, description, links and final chapter timestamps.
- [ ] Publish unlisted for review, then public; record URL in episode index.
