using NextORM.Core;
using NextORM.Sqlite;

using var connection = DemoDatabase.Open();
using var db = new SqliteDataContext(
    connection, new DataContextBuilder());

var orders = await db.From<Order>()
    .OrderBy(o => o.Id)
    .Select(o => new { o.Id, o.Status })
    .ToListAsync();

foreach (var order in orders)
    Console.WriteLine($"Order {order.Id}: {order.Status}");
