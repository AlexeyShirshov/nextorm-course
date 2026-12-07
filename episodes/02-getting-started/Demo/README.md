# Getting Started — CSV

Requires .NET 11 and NuGet access. The project references `nextorm.file` 1.1.4, which brings in the core `nextorm` package. No database server, SQLite provider or container.

```shell
dotnet run
```

Run from this directory, or use `dotnet run --project episodes/02-getting-started/Demo` from the repository root. Expected output:

```text
{"Id":1,"Status":"Paid","TotalCents":2550}
{"Id":3,"Status":"Paid","TotalCents":4250}
```

Edit the source `orders.csv` in a text editor. Append `4,Paid,1800`, save and rerun with build enabled. The project copies the source CSV next to the executable on each build, so the file is resolved consistently from any working directory. The output now also contains `{"Id":4,"Status":"Paid","TotalCents":1800}`. Restore the source CSV after testing.

Each order is serialized with the standard .NET `JsonSerializer.Serialize(order)` inside a `foreach` loop and printed as one compact JSON object per line, not as a JSON array. The plain Order class maps by exact header/property name; no attributes. The file provider is configured via `DataContextBuilder.UseCsv(path).CreateDataContext()` and reads the file directly. It is read-only. See [the v1.1.4 documentation](https://github.com/AlexeyShirshov/nextorm/blob/v1.1.4/docs/guide/39-file-queries.md). Local build and runtime verification of this revision are pending.
