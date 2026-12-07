using Microsoft.Data.SqlClient;
using NextORM.Examples.SqlServer.AdventureWorks;

// Reuse the upstream read-only demonstration database. No destructive reloads.
if (bool.TryParse(Environment.GetEnvironmentVariable("NEXTORM_EXAMPLES_RELOAD"), out var reload) && reload)
    throw new InvalidOperationException("Disable NEXTORM_EXAMPLES_RELOAD: the course host must not delete the upstream example volume.");

await using var database = await DemoDatabase.Start(null, CancellationToken.None);
await using (var connection = new SqlConnection(database.ConnectionString))
{
    await connection.OpenAsync();
    await using var command = connection.CreateCommand();
    command.CommandText = "SELECT COUNT_BIG(*) FROM Sales.SalesOrderHeader";
    Console.WriteLine($"AdventureWorks ready. Order count: {await command.ExecuteScalarAsync()}");
}

var settings = new SqlConnectionStringBuilder(database.ConnectionString);
Console.WriteLine($"Server: {settings.DataSource}; Database: {settings.InitialCatalog}");
Console.WriteLine("The connection string includes credentials. Keep this terminal private and do not record it.");
// Explicit opt-in; a default run never prints credentials.
if (args.Contains("--show-connection", StringComparer.Ordinal))
    Console.WriteLine(database.ConnectionString);
Console.WriteLine("Keep this process running while recording. Press Enter to stop and release the container.");
Console.ReadLine();
