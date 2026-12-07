# Getting Started — CSV

Requires .NET 11 and NuGet access. No database server, SQLite provider or container.

```shell
dotnet run
```

Run from this directory, or use `dotnet run --project episodes/02-getting-started/Demo` from the repository root. Expected output:

```text
1: Paid, 2550 cents
3: Paid, 4250 cents
```

Edit the source `orders.csv` in a text editor. Append `4,Paid,1800`, save and rerun with build enabled. The project copies the source CSV next to the executable on each build, so the file is resolved consistently from any working directory. The output now also contains `4: Paid, 1800 cents`. Restore the source CSV after testing.

The materialized list is printed using a simple `foreach` loop, one order per line. The plain Order class maps by exact header/property name; no attributes. FileContext reads the file directly and is read-only. See [the v1.1.3 documentation](https://github.com/AlexeyShirshov/nextorm/blob/v1.1.3/docs/guide/30-streaming-data.md#query-a-local-csv-or-excel-file). Local build and runtime verification of this revision are pending.
