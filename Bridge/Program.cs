using Bridge.Components;
using Bridge.Repositories;
using Bridge.Repositories.Contracts;
using Bridge.ViewModels;
using Bridge.Extensions;
using MudBlazor.Services;
using Bridge.Services;
using Bridge.ViewModels.Configurations;
using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Authentication.Negotiate;

const string BridgeKey = "Bridge";

var builder = WebApplication.CreateBuilder(args);

//var isDevEnv = builder.Environment.IsDevelopment() || builder.Environment.IsEnvironment("Local");

var configuration = new ConfigurationBuilder()
        .SetBasePath(Directory.GetCurrentDirectory())
        .AddJsonFile("appsettings.json")
        .AddJsonFile($"appsettings.{Environment.GetEnvironmentVariable("ASPNETCORE_ENVIRONMENT") ?? "Production"}.json", true)
        .Build();

// Add services to the container.
builder.Services.AddRazorComponents()
    .AddInteractiveServerComponents();

builder.Services.AddMudServices();
builder.Services.AddBlazorContextMenu();

// Services
builder.Services.AddScoped<AuthorisationService>();
builder.Services.AddScoped<StatusMonitorFunctionsService>();
builder.Services.AddScoped<NavigationHelperService>();
builder.Services.AddScoped<RgbHelperService>();
builder.Services.AddScoped<CloneService>();

// ViewModels
builder.Services.AddScoped<SchedulerViewModel>();
builder.Services.AddScoped<StatusMonitorViewModel>();
builder.Services.AddScoped<ConfigurationsViewModel>();
builder.Services.AddScoped<DepartmentsViewModel>();
builder.Services.AddScoped<InvoiceStatusesViewModel>();
builder.Services.AddScoped<UsersViewModel>();
builder.Services.AddScoped<TestHousesViewModel>();
builder.Services.AddScoped<PackingViewModel>();

// Repos
builder.Services.AddTransient<ISchedulerRepository, SchedulerRepository>();
builder.Services.AddTransient<IDepartmentRepository, DepartmentRepository>();
builder.Services.AddTransient<IUserRepository, UserRepository>();
builder.Services.AddTransient<IInvoiceStatusRepository, InvoiceStatusRepository>();
builder.Services.AddTransient<ITestHouseRepository, TestHouseRepository>();
builder.Services.AddTransient<IPackingNoteRepository, PackingNoteRepository>();

// Auth
builder.Services.AddScoped<IAuthorisationService, AuthorisationService>();
builder.Services.AddAuthentication(NegotiateDefaults.AuthenticationScheme).AddNegotiate();

builder.Services.AddAuthorization(options =>
{
    options.FallbackPolicy = options.DefaultPolicy;
});

builder.Services.ConfigureInsightDatabaseProvider(
            BridgeKey,
            configuration.GetConnectionString(BridgeKey) ?? throw new Exception($"{BridgeKey} database connection string not found."));

var app = builder.Build();

// Configure the HTTP request pipeline.
if (!app.Environment.IsDevelopment())
{
    app.UseExceptionHandler("/Error", createScopeForErrors: true);
    // The default HSTS value is 30 days. You may want to change this for production scenarios, see https://aka.ms/aspnetcore-hsts.
    app.UseHsts();
}

app.UseHttpsRedirection()
   .UseStaticFiles()
   .UseRouting()
   .UseAuthentication()
   .UseAuthorization()
   .UseAntiforgery();

app.MapRazorComponents<App>()
    .AddInteractiveServerRenderMode();

app.Run();
