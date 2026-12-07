using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;
using NextORM.Core;
using NextORM.Sqlite;

using var dataContext = new SqliteDataContext(
    "Data Source=:memory:", new DataContextBuilder().UseMultilineBatchSql());

var customers = new[] { (Id: 1, Name: "Amina"), (Id: 2, Name: "Ravi") };
var sampleOrders = new[]
{
    (Id: 1, CustomerId: 1, Status: "Paid", TotalCents: 2550),
    (Id: 2, CustomerId: 2, Status: "Pending", TotalCents: 1800),
    (Id: 3, CustomerId: 1, Status: "Paid", TotalCents: 4250),
};

var batch = dataContext.CreateBatchBuilder()
    .Raw("""
        create table customers (
            id integer primary key,
            name text not null
        )
        """)
    .Raw("""
        create table orders (
            id integer primary key,
            customer_id integer not null,
            status text not null,
            total_cents integer not null
        )
        """)
    .Insert<ICustomer>(insert => insert
        .Values(customers, customer => new { customer.Id, customer.Name }))
    .Insert<IOrder>(insert => insert
        .Values(sampleOrders, order => new
        {
            order.Id, order.CustomerId, order.Status, order.TotalCents
        }))
    .Query(db => db.From<IOrder>()
        .OrderBy(order => order.Id)
        .Select(order => new { order.Id, order.Status }));

if (args.Contains("--sql", StringComparer.Ordinal))
{
    Console.WriteLine(batch.ToSql());
    Console.WriteLine();
}

var orders = await batch.ToListAsync();

foreach (var order in orders)
{
    Console.WriteLine($"Order {order.Id}: {order.Status}");
}

[SqlTable("orders")]
public interface IOrder
{
    [Key]
    [Column("id")]
    int Id { get; set; }

    [Column("customer_id")]
    int CustomerId { get; set; }

    [Column("status")]
    string Status { get; set; }

    [Column("total_cents")]
    int TotalCents { get; set; }
}

[SqlTable("customers")]
public interface ICustomer
{
    [Key]
    [Column("id")]
    int Id { get; set; }

    [Column("name")]
    string Name { get; set; }
}
