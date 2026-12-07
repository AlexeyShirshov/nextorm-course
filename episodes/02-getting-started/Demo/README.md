# Getting Started demo

Requires the .NET 10 SDK and NuGet access. No external database.

```shell
dotnet run
dotnet run -- --sql
```

Run from this directory. The optional flag prints generated batch SQL, then the results. Expected output without the flag:

```text
Order 1: Paid
Order 2: Pending
Order 3: Paid
```

Source follows the [v1.1.3 Quickstart](https://github.com/AlexeyShirshov/nextorm/blob/v1.1.3/docs/ru/getting-started/02-quickstart.md). The optional SQL preview uses the documented BatchQuery.ToSql and UseMultilineBatchSql APIs. Build and runtime verification are pending.
