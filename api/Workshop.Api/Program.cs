using Workshop.Api;

var app = WebApplication.CreateBuilder(args).Build();

app.MapGet("/api/tasks", () => TaskCatalog.ListOpen());

app.Run();
