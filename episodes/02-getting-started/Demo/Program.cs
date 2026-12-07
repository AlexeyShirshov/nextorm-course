using NextORM.Core;

var path = Path.Combine(
    AppContext.BaseDirectory, "orders.csv");

var orders = FileContext.Csv(path)
    .From<Order>()
    .Where(o => o.Status == "Paid")
    .OrderBy(o => o.Id)
    .ToList();

foreach (var order in orders)
    Console.WriteLine($"{order.Id}: {order.Status}, {order.TotalCents} cents");
