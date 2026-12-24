namespace Workshop.Api;

public record WorkshopTask(int Id, string Title, bool Completed);

public static class TaskCatalog
{
    private static readonly WorkshopTask[] Tasks =
    [
        new(1, "Practicar un rollback", false),
        new(2, "Leer los logs de GitHub Actions", false),
        new(3, "Crear el proyecto de prueba", true)
    ];

    public static WorkshopTask[] ListOpen() => Tasks.Where(task => !task.Completed).ToArray();
}
