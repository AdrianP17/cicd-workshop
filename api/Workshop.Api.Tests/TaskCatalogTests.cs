using Workshop.Api;
using Xunit;

namespace Workshop.Api.Tests;

public class TaskCatalogTests
{
    [Fact]
    public void ListOpenReturnsOnlyPendingTasks()
    {
        var tasks = TaskCatalog.ListOpen();

        Assert.Equal(new[] { 1, 2 }, tasks.Select(task => task.Id));
    }
}
