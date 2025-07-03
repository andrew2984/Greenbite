using Bridge.InsightData;
using Bridge.InsightData.TEDatabase;
using Insight.Database;
using Insight.Database.Providers.MsSqlClient;
using Microsoft.AspNetCore.Mvc;
using Microsoft.Data.SqlClient;

namespace Bridge.Extensions;

/// <summary>
/// Extension methods for configuring and adding services to the <see cref="IServiceCollection"/>.
/// </summary>
public static class ServiceExtensions
{
    /// <summary>
    /// Configures the Insight database provider for Nexus connection. 
    /// </summary>
    /// <param name="services">The <see cref="IServiceCollection"/> to add the service to.</param>
    /// <param name="connectionName">The containing connection name.</param>
    /// <param name="connectionString">The containing connection string.</param>
    /// <returns>The <see cref="IServiceCollection"/> to allow for method chaining.</returns>
    public static IServiceCollection ConfigureInsightDatabaseProvider(
        this IServiceCollection services,
        string connectionName,
        string connectionString)
    {
        SqlInsightDbProvider.RegisterProvider();

        if (string.IsNullOrEmpty(connectionString)) throw new ApplicationException($"{connectionName} database connection string not found.");

        var connection = new SqlConnection(connectionString);

        return services
            .AddTransient(sp => connection.AsParallel<ISchedulerData>())
            .AddTransient(sp => connection.AsParallel<IUserData>())
            .AddTransient(sp => connection.AsParallel<IIInvoiceStatusData>())
            .AddTransient(sp => connection.AsParallel<ITestHouseData>())
            .AddTransient(sp => connection.AsParallel<IPackingNoteData>())
            .AddTransient(sp => connection.AsParallel<IDepartmentData>())
            .AddTransient(sp => connection.AsParallel<IWorkloadData>())
            .AddTransient(sp => connection.AsParallel<IOrdersData>())
            .AddTransient(sp => connection.AsParallel<ILoggerData>())
            .AddTransient(sp => connection.AsParallel<IEmailTemplateData>())
            .AddTransient(sp => connection.AsParallel<IAreaData>())
            .AddTransient(sp => connection.AsParallel<IEquipmentCategoryData>())
            .AddTransient(sp => connection.AsParallel<IManufacturerData>())
            .AddTransient(sp => connection.AsParallel<IWorkPatternData>())
            .AddTransient(sp => connection.AsParallel<IPrivilegeData>())
            .AddTransient(sp => connection.AsParallel<IActionLogData>())
            .AddTransient(sp => connection.AsParallel<ICustomScheduleCellData>());
    }
}