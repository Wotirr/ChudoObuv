using System.ComponentModel.DataAnnotations.Schema;
using System.IO;

namespace ChudoObuv.Models;

public class Product
{
    public int Id { get; set; }
    public string Name { get; set; } = "";
    public int CategoryId { get; set; }
    public Category Category { get; set; } = null!;
    public int SubcategoryId { get; set; }
    public Subcategory Subcategory { get; set; } = null!;
    public int ManufacturerId { get; set; }
    public Manufacturer Manufacturer { get; set; } = null!;
    public string? Description { get; set; }
    public string? Composition { get; set; }
    public decimal Price { get; set; }
    public string? Image { get; set; }
    public List<StockItem> StockItems { get; set; } = [];

    public string Title => $"{Manufacturer.Name}  |  {Name}";
    public string Photo
    {
        get
        {
            var path = Path.Combine(AppContext.BaseDirectory, "Resources", "Images", Path.GetFileName(Image ?? ""));
            return File.Exists(path) ? path : "pack://application:,,,/ChudoObuv;component/Resources/picture.png";
        }
    }
    public int Count => StockItems.Sum(s => s.Quantity);
    public string Availability => Count > 5 ? "много" : "мало";
    public bool Low => Count <= 3;
    [NotMapped]
    public bool Discount { get; set; }
    public decimal CurrentPrice => Discount ? Math.Round(Price * 0.75m, 2, MidpointRounding.AwayFromZero) : Price;
}
