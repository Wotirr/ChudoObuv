using ChudoObuv.Data;
using ChudoObuv.Models;
using ChudoObuv.Services;
using System.ComponentModel;
using System.Windows;
using System.Windows.Controls;

namespace ChudoObuv;

public partial class MainWindow : Window
{
    private readonly StoreService service = new(new StoreDbContext());
    private readonly List<OrderItem> cart = [];
    private List<Product> products = [];
    private User? user;
    private bool busy;
    private bool returnToOrders;

    public MainWindow()
    {
        InitializeComponent();
    }

    private void InvalidDate(object sender, DatePickerDateValidationErrorEventArgs e)
    {
        e.ThrowException = false;
        Warn("Введите существующую дату в формате ДД.ММ.ГГГГ.");
    }

    private void QuantityChanged(object sender, TextChangedEventArgs e)
    {
        var input = (TextBox)sender;
        if (!input.Text.All(char.IsAsciiDigit))
        {
            input.Clear();
            Warn("Для количества пар используйте только цифры.");
        }
    }

    private void Warn(string message) => MessageBox.Show(this, message, "Проверьте данные", MessageBoxButton.OK, MessageBoxImage.Warning);
    private bool Ask(string text) => MessageBox.Show(this, text, "Подтверждение", MessageBoxButton.YesNo,
        MessageBoxImage.Question, MessageBoxResult.No) == MessageBoxResult.Yes;
    private static Visibility Visible(bool show) => show ? Visibility.Visible : Visibility.Collapsed;

    private async Task RunAsync(Func<Task> action)
    {
        if (busy)
            return;
        busy = true;
        IsEnabled = false;
        try
        {
            await action();
        }
        catch (InvalidOperationException ex)
        {
            Warn(ex.Message);
        }
        catch (Exception ex)
        {
            MessageBox.Show(this, "Не удалось выполнить операцию. Проверьте подключение к SQL Server и повторите попытку.\n\n"
                + ex.GetBaseException().Message, "Ошибка работы с данными", MessageBoxButton.OK, MessageBoxImage.Error);
        }
        finally
        {
            busy = false;
            IsEnabled = true;
        }
    }

    private async void Start(object sender, RoutedEventArgs e) => await RunAsync(async () =>
    {
        var categories = await service.CategoriesAsync();
        categories.Insert(0, "Все категории");
        Category.ItemsSource = categories;
        Category.SelectedIndex = 0;
        SetUser(null);
        await ReloadAsync();
    });

    private async Task ReloadAsync()
    {
        products = await service.CatalogAsync(DateTime.Today);
        ApplyFilter();
    }

    private void SetUser(User? value)
    {
        user = value;
        FullName.Text = user?.FullName ?? "";
        Login.Text = "";
        Login.Visibility = Visible(user == null);
        Sign.Content = user == null ? "Войти" : "Выйти";
        Filters.Visibility = Visible(user != null);
        CartButton.Visibility = Visible(user != null);
        OrdersButton.Visibility = Visible(user?.Staff == true);
        Editing.Visibility = Visible(user?.Admin == true);
        History.ItemsSource = null;
        ResetFilters();
        cart.Clear();
        ShowCatalog();
    }

    private async void SignClick(object sender, RoutedEventArgs e) => await RunAsync(async () =>
    {
        if (user != null)
        {
            if (cart.Count != 0 && !Ask("При выходе корзина очистится. Выйти?"))
                return;
            SetUser(null);
        }
        else
        {
            if (string.IsNullOrWhiteSpace(Login.Text))
                throw new InvalidOperationException("Введите логин в поле рядом с кнопкой «Войти». Пароль не нужен.");
            SetUser(await service.LoginAsync(Login.Text));
        }
        await ReloadAsync();
    });

    private void Switch(FrameworkElement page, string title)
    {
        foreach (var panel in new FrameworkElement[] { Catalog, Details, Basket, HistoryView })
            panel.Visibility = Visible(panel == page);
        Back.Visibility = Visible(page != Catalog || returnToOrders);
        Heading.Text = title;
        Title = "Чудо Обувь — " + title;
    }

    private void ShowCatalog()
    {
        returnToOrders = false;
        Switch(Catalog, "Каталог");
    }

    private void GoBack(object sender, RoutedEventArgs e)
    {
        if (returnToOrders && Catalog.Visibility == Visibility.Visible)
            ShowOrders(sender, e);
        else if (HistoryView.Visibility == Visibility.Visible)
            ShowCatalog();
        else
            Switch(Catalog, "Каталог");
    }

    private void ApplyFilter()
    {
        if (Cards == null)
            return;
        var category = Category.SelectedIndex > 0 ? Category.SelectedItem as string : null;
        Cards.ItemsSource = StoreService.Filter(products, Search.Text, category, Sort.SelectedIndex).ToList();
    }

    private void FilterChanged(object sender, RoutedEventArgs e) => ApplyFilter();

    private void ResetFilters()
    {
        Search.Clear();
        Category.SelectedIndex = 0;
        Sort.SelectedIndex = 0;
    }

    private async void OpenProduct(object sender, RoutedEventArgs e) => await RunAsync(async () =>
    {
        if (user == null)
            return;
        var selected = (Product)((Button)sender).DataContext;
        await ReloadAsync();
        var product = products.FirstOrDefault(p => p.Id == selected.Id);
        if (product == null)
        {
            Warn("Этой модели больше нет в каталоге. Выберите другой товар.");
            return;
        }
        Details.DataContext = product;
        Details.ScrollToTop();
        Switch(Details, "О модели");
        var stock = product.StockItems.OrderBy(s => s.Size.Value).ToList();
        SizeRange.Text = "Размерный ряд: " + string.Join(", ", stock.Select(s => s.Size.Value.ToString("0.#")));
        Sizes.ItemsSource = stock.Where(s => s.Quantity > 0).ToList();
        Sizes.SelectedIndex = 0;
        Quantity.Text = "1";
        BuyPanel.Visibility = Visible(product.Count > 0);
    });

    private void Add(object sender, RoutedEventArgs e)
    {
        if (user == null || Sizes.SelectedItem is not StockItem stock ||
            !int.TryParse(Quantity.Text, out int count) || count < 1)
        {
            Warn("Выберите размер и введите целое количество пар от 1.");
            return;
        }
        var line = cart.Find(i => i.StockItemId == stock.Id);
        if (count > stock.Quantity - (line?.Quantity ?? 0))
        {
            Warn($"Доступно пар: {stock.Quantity}. Уже в корзине: {line?.Quantity ?? 0}. Уменьшите количество.");
            return;
        }
        if (line == null)
        {
            cart.Add(new OrderItem
            {
                StockItem = stock,
                StockItemId = stock.Id,
                Quantity = count,
                UnitPrice = stock.Product.CurrentPrice
            });
        }
        else
        {
            line.StockItem = stock;
            line.UnitPrice = stock.Product.CurrentPrice;
            line.Quantity += count;
        }
        Switch(Catalog, "Каталог");
    }

    private void EmptyCart()
    {
        cart.Clear();
        UpdateCart();
    }

    private void UpdateCart()
    {
        CartRows.ItemsSource = cart.ToList();
        Total.Text = $"Итого: {cart.Sum(i => i.Amount):N2} ₽";
    }

    private void ShowCart(object sender, RoutedEventArgs e)
    {
        Switch(Basket, "Корзина");
        UpdateCart();
        CartRows.SelectedIndex = 0;
    }

    private void Adjust(int delta)
    {
        if (CartRows.SelectedItem is not OrderItem line)
        {
            Warn("Сначала выберите позицию в корзине.");
            return;
        }
        if (delta == 0 || line.Quantity + delta == 0)
            cart.Remove(line);
        else if (line.Quantity + delta > line.StockItem.Quantity)
            Warn("Больше пар этого размера нет. Выберите другой размер.");
        else
            line.Quantity += delta;
        UpdateCart();
        CartRows.SelectedItem = cart.Contains(line) ? line : cart.FirstOrDefault();
    }

    private void More(object sender, RoutedEventArgs e) => Adjust(1);
    private void Less(object sender, RoutedEventArgs e) => Adjust(-1);
    private void Remove(object sender, RoutedEventArgs e) => Adjust(0);
    private void Clear(object sender, RoutedEventArgs e)
    {
        if (cart.Count > 0 && Ask("Убрать все товары из корзины?"))
            EmptyCart();
    }

    private async void Confirm(object sender, RoutedEventArgs e)
    {
        if (cart.Count == 0)
        {
            Warn("Корзина пуста. Выберите товары в каталоге.");
            return;
        }
        if (user == null)
            return;
        if (!Ask($"Оформить заказ на имя {user.FullName}?\n{Total.Text}"))
            return;
        await RunAsync(async () =>
        {
            int id = await service.CreateAsync(user.Id, cart);
            EmptyCart();
            ShowCatalog();
            MessageBox.Show(this, $"Заказ №{id} сохранён.", "Заказ оформлен", MessageBoxButton.OK, MessageBoxImage.Information);
            await ReloadAsync();
            if (user.Staff)
                await LoadOrdersAsync(id);
        });
    }

    private async Task LoadOrdersAsync(int? id = null)
    {
        if (user?.Staff != true)
            return;
        var orders = await service.OrdersAsync(user.Id);
        returnToOrders = false;
        Switch(HistoryView, "Заказы");
        History.ItemsSource = orders;
        History.SelectedItem = orders.FirstOrDefault(o => o.Id == id) ?? orders.FirstOrDefault();
        if (History.SelectedItem != null)
            History.ScrollIntoView(History.SelectedItem);
    }

    private async void ShowOrders(object sender, RoutedEventArgs e) => await RunAsync(() => LoadOrdersAsync());

    private void ChooseOrder(object sender, SelectionChangedEventArgs e)
    {
        var order = History.SelectedItem as Order;
        Lines.ItemsSource = order?.Items;
        OrderHeading.Text = order == null ? "Состав заказа" : $"Состав заказа №{order.Id} — {order.Total:N2} ₽";
        OrderDate.SelectedDate = order?.OrderDate;
    }

    private async void NewOrder(object sender, RoutedEventArgs e)
    {
        if (cart.Count > 0 && !Ask("Начать новый заказ? Текущая корзина будет очищена."))
            return;
        EmptyCart();
        ResetFilters();
        returnToOrders = true;
        Switch(Catalog, "Каталог");
        await RunAsync(ReloadAsync);
    }

    private void DeleteOrder(object sender, RoutedEventArgs e) => Edit("order");
    private void DeleteLine(object sender, RoutedEventArgs e) => Edit("line");
    private void SaveDate(object sender, RoutedEventArgs e) => Edit("date");

    private async void Edit(string mode)
    {
        if (user == null || History.SelectedItem is not Order order)
        {
            Warn("Выберите заказ в верхней таблице.");
            return;
        }
        var line = Lines.SelectedItem as OrderItem;
        if (mode == "line" && line == null)
        {
            Warn("Выберите товар в составе заказа.");
            return;
        }
        DateTime? date = order.OrderDate;
        if (mode == "order")
            date = null;
        if (mode == "date")
            date = OrderDate.SelectedDate;
        if (mode == "date" && date == null)
        {
            Warn("Выберите дату в календаре.");
            return;
        }
        string question = mode switch
        {
            "order" => $"Удалить заказ №{order.Id} целиком? Отменить удаление нельзя.",
            "line" => $"Удалить «{line!.StockItem.Product.Name}» из заказа №{order.Id}? Остаток будет восстановлен.",
            _ => $"Изменить дату заказа №{order.Id} на {date:dd.MM.yyyy}?"
        };
        if (!Ask(question))
        {
            OrderDate.SelectedDate = order.OrderDate;
            return;
        }
        await RunAsync(async () =>
        {
            await service.ChangeAsync(user.Id, order, date, mode == "line" ? line!.Id : null);
            await LoadOrdersAsync(order.Id);
            await ReloadAsync();
        });
    }

    private void ClosingApp(object? sender, CancelEventArgs e)
    {
        e.Cancel = busy || cart.Count > 0 && !Ask("В корзине остались товары. Выйти без оформления заказа?");
    }
}
