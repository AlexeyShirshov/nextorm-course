# Shared demo data

Reuse the existing Nextorm sample databases rather than maintain another full course schema.

- [Database guide](Database/README.md): AdventureWorks 2022 as the main relational dataset, SQLite Quickstart for relational examples and isolated writes, Aviasales and ClickHouse for provider-specific topics.
- [Relationship map](Database/README.md#relationship-map): one-to-many and many-to-many with an explicit junction.
- [AdventureWorks SQL verification](Database/adventureworks/verify.sql): read-only queries confirming the schema and relationships.
- [Pilot CSV](../episodes/02-getting-started/Demo/orders.csv): a manually editable file for the first query.
- [SQLite quickstart](Database/sqlite/quickstart.sql): the original three-order fixture.

Course demos will pin released Nextorm packages and use only the columns needed for each example. The main repository's generated models and queries are references; not all generated types include navigation properties. No database binaries, production data or secrets are committed.
