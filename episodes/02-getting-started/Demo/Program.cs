using System.Text.Json;
using NextORM.Core;

var path = Path.Combine(
    AppContext.BaseDirectory, "orders.csv");

using var context = new DataContextBuilder()
    .UseCsv(path)
    .CreateDataContext();

var orders = context.From<Order>()
    .Where(o => o.Status == "Paid")
    .OrderBy(o => o.Id)
    .ToList();

foreach (var order in orders)
    Console.WriteLine(JsonSerializer.Serialize(order));
