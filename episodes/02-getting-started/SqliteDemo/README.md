# Optional SQLite follow-on demo

This preserves the earlier relational example; it is not shown in the CSV-first pilot. Requires .NET 11 and NuGet access. The `nextorm` and `nextorm.sqlite` packages are pinned to 1.1.4. Run from this directory:

```shell
dotnet run
```

Expected output:

```text
Order 1: Paid
Order 2: Pending
Order 3: Paid
```

- Program.cs: one typed SELECT and its result.
- Order.cs: ordinary mapped class.
- DemoDatabase.cs: prepares an in-memory SQLite connection using the shared SQL fixture embedded during build. It is recording infrastructure, not a Nextorm API example. The SQLite provider supplies Microsoft.Data.Sqlite transitively.

No server or container required. No batches, Nextorm inserts, raw SQL APIs or entity interfaces in the demonstrated query. SQL logging is covered in episode 20. Local build/run of this revised demo remains to be verified.
