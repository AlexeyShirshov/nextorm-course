using System.Text.Json;
using NextORM.Core;

var path = Path.Combine(
    AppContext.BaseDirectory, "orders.csv");

var orders = FileContext.Csv(path)
    .From<Order>()
    .Where(o => o.Status == "Paid")
    .OrderBy(o => o.Id)
    .ToList();

var json = JsonSerializer.Serialize(orders,
    new JsonSerializerOptions { WriteIndented = true });

Console.WriteLine(json);
