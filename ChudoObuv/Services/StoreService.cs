using ChudoObuv.Data;
using ChudoObuv.Models;
using Microsoft.EntityFrameworkCore;
using System.Data;

namespace ChudoObuv.Services;

public class StoreService(StoreDbContext context)
{
    public async Task<User> LoginAsync(string login)
    {
        context.ChangeTracker.Clear();
        return await context.Users.Include(u => u.Role).SingleOrDefaultAsync(u => u.Login == login.Trim())
            ?? throw new InvalidOperationException("Логин не найден. Проверьте написание и повторите вход.");
    }

    public async Task<List<string>> CategoriesAsync()
    {
        return await context.Categories.OrderBy(c => c.Name).Select(c => c.Name).ToListAsync();
    }

    public async Task<List<Product>> CatalogAsync(DateTime today)
    {
        context.ChangeTracker.Clear();
        var end = new DateTime(today.Year, today.Month, 1);
        var start = end.AddMonths(-1);
        var ordered = await context.Lines.Where(i => i.Order.OrderDate >= start && i.Order.OrderDate < end)
            .Select(i => i.StockItem.ProductId).Distinct().ToListAsync();
        var products = await context.Products.Include(p => p.Category)
            .Include(p => p.Manufacturer).Include(p => p.StockItems).ThenInclude(s => s.Size)
            .OrderBy(p => p.Id).ToListAsync();
        foreach (var p in products)
            p.Discount = !ordered.Contains(p.Id);
        return products;
    }

    public static IEnumerable<Product> Filter(IEnumerable<Product> products, string query, string? category, int sort)
    {
        query = query.Trim();
        if (category != null)
            products = products.Where(p => p.Category.Name == category);

        if (query != "")
        {
            products = products.Where(p => p.Name.Contains(query, StringComparison.CurrentCultureIgnoreCase)
                || (p.Description != null && p.Description.Contains(query, StringComparison.CurrentCultureIgnoreCase)));
        }

        if (sort == 1)
            return products.OrderBy(p => p.CurrentPrice);
        if (sort == 2)
            return products.OrderByDescending(p => p.CurrentPrice);
        return products;
    }

    private async Task CheckAsync(int userId, bool staff = false, bool admin = false)
    {
        var user = await context.Users.AsNoTracking().Include(u => u.Role).FirstOrDefaultAsync(u => u.Id == userId);
        if (user == null || (staff && !user.Staff) || (admin && !user.Admin))
            throw new InvalidOperationException("Недостаточно прав. Войдите под подходящей учётной записью.");
    }

    public async Task<int> CreateAsync(int userId, List<OrderItem> cart)
    {
        if (cart.Count == 0 || cart.Any(i => i.Quantity <= 0))
            throw new InvalidOperationException("Проверьте состав заказа и количество пар.");
        await using var transaction = await context.Database.BeginTransactionAsync(IsolationLevel.Serializable);
        await CheckAsync(userId);
        var today = DateTime.Today;
        await CatalogAsync(today);
        var order = new Order { UserId = userId, OrderDate = today };
        foreach (var line in cart)
        {
            var stock = await context.Stock.FindAsync(line.StockItemId);
            if (stock == null || line.Quantity > stock.Quantity || stock.Product.CurrentPrice != line.UnitPrice)
                throw new InvalidOperationException("Остаток или цена изменились. Очистите корзину и заново выберите товары.");
            stock.Quantity -= line.Quantity;
            order.Items.Add(new OrderItem
            {
                StockItemId = stock.Id,
                Quantity = line.Quantity,
                UnitPrice = line.UnitPrice
            });
        }
        context.Orders.Add(order);
        await context.SaveChangesAsync();
        await transaction.CommitAsync();
        return order.Id;
    }

    public async Task<List<Order>> OrdersAsync(int actor)
    {
        context.ChangeTracker.Clear();
        await CheckAsync(actor, staff: true);
        return await context.Orders.Include(o => o.User)
            .Include(o => o.Items).ThenInclude(i => i.StockItem).ThenInclude(s => s.Size)
            .Include(o => o.Items).ThenInclude(i => i.StockItem).ThenInclude(s => s.Product).ThenInclude(p => p.Manufacturer)
            .ToListAsync();
    }

    public async Task ChangeAsync(int actor, Order original, DateTime? date, int? removeLine = null)
    {
        await using var transaction = await context.Database.BeginTransactionAsync(IsolationLevel.Serializable);
        context.ChangeTracker.Clear();
        await CheckAsync(actor, staff: true, admin: date != null || removeLine != null);
        var order = await context.Orders.Include(o => o.Items).ThenInclude(i => i.StockItem)
            .SingleOrDefaultAsync(o => o.Id == original.Id);
        if (order == null || order.OrderDate != original.OrderDate ||
            !order.Items.Select(i => i.Id).ToHashSet().SetEquals(original.Items.Select(i => i.Id)))
            throw new InvalidOperationException("Заказ изменён. Откройте список заказов заново.");
        if (date == null)
        {
            foreach (var item in order.Items)
                item.StockItem.Quantity += item.Quantity;
            context.Orders.Remove(order);
        }
        else
        {
            order.OrderDate = date.Value.Date;
            if (removeLine != null)
            {
                var item = order.Items.Single(i => i.Id == removeLine);
                item.StockItem.Quantity += item.Quantity;
                context.Lines.Remove(item);
            }
        }
        await context.SaveChangesAsync();
        await transaction.CommitAsync();
    }
}
