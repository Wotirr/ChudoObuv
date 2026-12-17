namespace ChudoObuv.Models;

public class User
{
    public int Id { get; set; }
    public string Login { get; set; } = "";
    public string FirstName { get; set; } = "";
    public string LastName { get; set; } = "";
    public string? Patronymic { get; set; }
    public int RoleId { get; set; }
    public Role Role { get; set; } = null!;
    public string FullName => $"{LastName} {FirstName} {Patronymic}".Trim();
    public bool Admin => Role.Name == "Администратор";
    public bool Staff => Admin || Role.Name == "Менеджер";
}
