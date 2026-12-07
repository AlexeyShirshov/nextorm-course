using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;
using NextORM.Core;

[SqlTable("orders")]
public sealed class Order
{
    [Key, Column("id")]
    public int Id { get; set; }

    [Column("status")]
    public string Status { get; set; } = "";

    [Column("total_cents")]
    public int TotalCents { get; set; }
}
