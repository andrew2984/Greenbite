using Bridge;
using Bridge.Components;
using Bridge.Extensions;
using Bridge.HaloRequests;
using Bridge.Repositories;
using Bridge.Repositories.Contracts;
using Bridge.Services;
using Bridge.Services.API;
using Bridge.Services.API.Interface;
using Bridge.ViewModels;
using Bridge.ViewModels.Configurations;
using Microsoft.AspNetCore.Authentication.Negotiate;
using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Components.Server.Circuits;
using Microsoft.Extensions.DependencyInjection;
using Microsoft.Extensions.Hosting;
using Microsoft.JSInterop;
using MudBlazor.Extensions;
using MudBlazor.Services;
using Serilog;
using System.Text;
using System.Web;

const string BridgeKey = "Bridge";

var builder = WebApplication.CreateBuilder(args);

var environment = Environment.GetEnvironmentVariable("ASPNETCORE_ENVIRONMENT");
//var isDevEnv = builder.Environment.IsDevelopment() || builder.Environment.IsEnvironment("Local");

/*var configuration = new ConfigurationBuilder()
        .SetBasePath(Directory.GetCurrentDirectory())
        .AddJsonFile("appsettings.json")
        .AddJsonFile($"appsettings.{environment ?? "DevServer"}.json", true, true)
        .Build();*/

builder.Configuration
        .SetBasePath(Directory.GetCurrentDirectory())
        .AddJsonFile("appsettings.json")
        .AddJsonFile($"appsettings.{"DevServer"}.json", true, true);

// Add services to the container.
builder.Services.AddRazorComponents()
    .AddInteractiveServerComponents();

builder.Services.AddMudServicesWithExtensions();
builder.Services.AddBlazorContextMenu();
builder.Services.AddControllers();
builder.Services.AddEndpointsApiExplorer();
builder.Services.AddHttpContextAccessor();

// Services
builder.Services.AddScoped<IAuthorisationService, AuthorisationService>();
builder.Services.AddScoped<StatusMonitorFunctionsService>();
builder.Services.AddScoped<NavigationHelperService>();
builder.Services.AddScoped<RgbHelperService>();
builder.Services.AddScoped<CloneService>();
builder.Services.AddScoped<HaloAccessTokenService>();
builder.Services.AddSingleton<TENumberToStringService>();
builder.Services.AddSingleton<BusinessDayHelperService>();
builder.Services.AddSingleton<IUserOnlineService, UserOnlineService>();
builder.Services.AddScoped<PropertyRetrieverService>();
builder.Services.AddScoped<EmailControllerService>();
builder.Services.AddScoped<EmailHandlerService>();
builder.Services.AddScoped<SchedulerCalculationService>();
builder.Services.AddScoped<PrivilegeHelperService>();
builder.Services.AddScoped<UndoService>();
builder.Services.AddScoped<JsonSerialiseService>();
builder.Services.AddSingleton<SchedulerEditModeService>();
builder.Services.AddScoped<ErrorLogService>();
builder.Services.AddScoped<LoadingOverlayService>();
builder.Services.AddScoped<TooltipService>();
builder.Services.AddScoped<FileHandlerService>();
builder.Services.AddScoped<ActiveDirectoryService>();
builder.Services.AddScoped<CircuitHandler>((sp)
    => new CircuitHandlerService(sp.GetRequiredService<IUserOnlineService>(), sp.GetRequiredService<IAuthorisationService>()));

// ViewModels
builder.Services.AddScoped<SchedulerViewModel>();
builder.Services.AddScoped<StatusMonitorViewModel>();
builder.Services.AddScoped<ConfigurationsViewModel>();
builder.Services.AddScoped<DepartmentsViewModel>();
builder.Services.AddScoped<SchedulerCellsViewModel>();
builder.Services.AddScoped<InvoiceStatusesViewModel>();
builder.Services.AddScoped<UsersViewModel>();
builder.Services.AddScoped<TestHousesViewModel>();
builder.Services.AddScoped<PackingViewModel>();
builder.Services.AddScoped<WorkloadViewModel>();
builder.Services.AddScoped<OrdersViewModel>();
builder.Services.AddScoped<LoggerViewModel>();
builder.Services.AddScoped<LabelsViewModel>();
builder.Services.AddScoped<EmailTemplatesConfigViewModel>();
builder.Services.AddSingleton<AssetViewModel>();
builder.Services.AddScoped<WorkPatternsViewModel>();

// Repos
builder.Services.AddTransient<ISchedulerRepository, SchedulerRepository>();
builder.Services.AddTransient<IDepartmentRepository, DepartmentRepository>();
builder.Services.AddTransient<ICustomScheduleCellRepository, CustomScheduleCellRepository>();
builder.Services.AddTransient<IUserRepository, UserRepository>();
builder.Services.AddTransient<IInvoiceStatusRepository, InvoiceStatusRepository>();
builder.Services.AddTransient<ITestHouseRepository, TestHouseRepository>();
builder.Services.AddTransient<IPackingNoteRepository, PackingNoteRepository>();
builder.Services.AddTransient<IWorkloadRepository, WorkloadRepository>();
builder.Services.AddTransient<IOrdersRepository, OrdersRepository>();
builder.Services.AddTransient<ILoggerRepository, LoggerRepository>();
builder.Services.AddTransient<IAreasRepository, AreaRepository>();
builder.Services.AddTransient<IEquipmentCategoryRepository, EquipmentCategoryRepository>();
builder.Services.AddTransient<IManufacturerRepository, ManufacturerRepository>();
builder.Services.AddTransient<IEmailTemplateRepository, EmailTemplateRepository>();
builder.Services.AddTransient<IWorkPatternRepository, WorkPatternRepository>();
builder.Services.AddTransient<IPrivilegeRepository, PrivilegeRepository>();
builder.Services.AddTransient<IActionLogRepository, ActionLogRepository>();

// Auth
builder.Services.AddScoped<IAuthorisationService, AuthorisationService>();
builder.Services.AddAuthentication(NegotiateDefaults.AuthenticationScheme).AddNegotiate();

// API
builder.Services.AddSingleton<ITestMeController, TestMeController>();

// AutoMapper
builder.Services.AddAutoMapper(x => x.AddProfile(typeof(AutoMapping)));

// Halo
builder.Services.AddScoped<HaloAuthorisation>();
var haloResource = builder.Configuration.GetSection("HaloAPISettings")["ResourceURI"];
builder.Services.AddHttpClient("HaloClient", client =>
{
    client.BaseAddress = new Uri(haloResource);
});

builder.Services.AddAuthorization(options =>
{
    options.FallbackPolicy = options.DefaultPolicy;
});

builder.Services.ConfigureInsightDatabaseProvider(
            BridgeKey,
            builder.Configuration.GetConnectionString(BridgeKey) ?? throw new Exception($"{BridgeKey} database connection string not found."));

var app = builder.Build();

// Configure the HTTP request pipeline.
if (!app.Environment.IsDevelopment())
{
    app.UseExceptionHandler("/Error", createScopeForErrors: true);
    // The default HSTS value is 30 days. You may want to change this for production scenarios, see https://aka.ms/aspnetcore-hsts.
    app.UseHsts();
}

app.Use(MudExWebApp.MudExMiddleware);

app.UseHttpsRedirection()
   .UseStaticFiles()
   .UseRouting()
   .UseAuthentication()
   .UseAuthorization()
   .UseAntiforgery();

app.MapControllers();

app.MapRazorComponents<App>()
    .AddInteractiveServerRenderMode();

app.Run();
