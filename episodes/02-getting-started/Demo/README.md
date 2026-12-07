# Getting Started — CSV

Requires .NET 11 and NuGet access. No database server, SQLite provider or container.

```shell
dotnet run
```

Run from this directory, or use `dotnet run --project episodes/02-getting-started/Demo` from the repository root. Expected output:

```json
[
  {
    "Id": 1,
    "Status": "Paid",
    "TotalCents": 2550
  },
  {
    "Id": 3,
    "Status": "Paid",
    "TotalCents": 4250
  }
]
```

Edit the source `orders.csv` in a text editor. Append `4,Paid,1800`, save and rerun with build enabled. The project copies the source CSV next to the executable on each build, so the file is resolved consistently from any working directory. The JSON array now also contains an object with `Id: 4`, `Status: "Paid"` and `TotalCents: 1800`. Restore the source CSV after testing.

The materialized list is serialized as formatted JSON using the standard .NET `System.Text.Json` library, not a Nextorm-specific export API. The plain Order class maps by exact header/property name; no attributes. FileContext reads the file directly and is read-only. See [the v1.1.3 documentation](https://github.com/AlexeyShirshov/nextorm/blob/v1.1.3/docs/guide/30-streaming-data.md#query-a-local-csv-or-excel-file). Local build and runtime verification of this revision are pending.
