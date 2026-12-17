using Microsoft.EntityFrameworkCore;
using ChudoObuv.Models;

namespace ChudoObuv.Data;

public class StoreDbContext : DbContext
{
    public StoreDbContext() { }

    public StoreDbContext(DbContextOptions<StoreDbContext> options) : base(options) { }

    public DbSet<User> Users => Set<User>();
    public DbSet<Product> Products => Set<Product>();
    public DbSet<StockItem> Stock => Set<StockItem>();
    public DbSet<Order> Orders => Set<Order>();
    public DbSet<OrderItem> Lines => Set<OrderItem>();
    public DbSet<Category> Categories => Set<Category>();

    protected override void OnConfiguring(DbContextOptionsBuilder optionsBuilder)
    {
        if (!optionsBuilder.IsConfigured)
            optionsBuilder.UseSqlServer("Server=mssql;Database=ispp4110;User Id=ispp4110;Password=4110;TrustServerCertificate=True;");
    }

    protected override void OnModelCreating(ModelBuilder modelBuilder)
    {
        modelBuilder.Entity<Role>().ToTable("Role");
        modelBuilder.Entity<User>().ToTable("User");
        modelBuilder.Entity<Category>().ToTable("Category");
        modelBuilder.Entity<Subcategory>().ToTable("Subcategory");
        modelBuilder.Entity<Manufacturer>().ToTable("Manufacturer");
        modelBuilder.Entity<Product>().ToTable("Product");
        modelBuilder.Entity<StockItem>().ToTable("StockItem");
        modelBuilder.Entity<Order>().ToTable("Order");
        modelBuilder.Entity<OrderItem>().ToTable("OrderItem");
        modelBuilder.Entity<Product>().Property(p => p.Price).HasPrecision(10, 2);
        modelBuilder.Entity<OrderItem>().Property(p => p.UnitPrice).HasPrecision(10, 2);
        modelBuilder.Entity<ShoeSize>().ToTable("Size").Property(s => s.Value).HasPrecision(3, 1);
        modelBuilder.Entity<Order>().Property(o => o.OrderDate).HasColumnType("date");
    }
}
