# 27 — One-to-One

Status: planned. Target duration: 4:30 (3–5 minutes acceptable).

## Learning outcome

Load an optional one-to-one reference with explicit key mapping and preserve parents without a matching dependent.

## Database and models

AdventureWorks: Person.Person ↔ HumanResources.Employee, shared BusinessEntityID. Person is principal; Employee uses its unique primary key as foreign key. Confirm the constraint and select a person who is an employee and one who is not. Map only the necessary columns; Employee is not in the existing generated sample context.

Use the [shared database guide](../../shared/Database/README.md) and read-only [verification SQL](../../shared/Database/adventureworks/verify.sql). Do not modify the shared AdventureWorks database.

## Storyboard

| Time | Screen and narration intent |
|---|---|
| 00:00–00:20 | Show a person and their optional employee record; distinguish zero-or-one from a child collection. |
| 00:20–00:50 | Show the shared BusinessEntityID and database uniqueness guarantee. |
| 00:50–02:10 | Define the minimal Person and Employee models and a writable nullable Person.Employee property. Register HasOneToOne with explicit key selectors. |
| 02:10–03:10 | Load both selected persons with the supported JoinInto reference overload using LEFT semantics. |
| 03:10–04:10 | Show emitted SQL and one populated / one null reference. Explain that mapping does not create or validate uniqueness in the database. |
| 04:10–04:30 | Summarize optional references; mention that INNER semantics would omit unmatched parents. |

## References

- [Official Nextorm documentation: relationships](https://github.com/AlexeyShirshov/nextorm/blob/main/docs/ru/relationships/relationships.md)
- [Official Nextorm documentation: eager-loading](https://github.com/AlexeyShirshov/nextorm/blob/main/docs/ru/relationships/eager-loading.md)

## Preparation and acceptance

- [ ] Pin a released Nextorm package version and document provider prerequisites.
- [ ] Create a reproducible Demo project with explicit mappings, build and run it.
- [ ] Inspect actual AdventureWorks key/FK metadata and identify two stable person IDs using verify.sql.
- [ ] Confirm actual output contains the employee record and a null navigation; do not claim a schema constraint is created by Nextorm.
- [ ] If a shared-key pair is absent in the installed dataset, use an isolated SQLite person/profile fixture with a unique FK instead and document the substitution.
- [ ] Write the verbatim narration and screen actions using the [script template](../../templates/episode-script.md); time a rehearsal.
- [ ] Record and edit; verify code, subtitles, duration and audio.
- [ ] Prepare youtube.md, upload unlisted for review, then publish and update the episode index.
