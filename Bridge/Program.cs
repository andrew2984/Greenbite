using Bridge.Components;
using Bridge.Repositories;
using Bridge.Repositories.Contracts;
using Bridge.ViewModels;
using Bridge.Extensions;
using Microsoft.Data.SqlClient;
using MudBlazor.Services;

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

// ViewModels
builder.Services.AddScoped<SchedulerViewModel>();

// Repos
builder.Services.AddTransient<ISchedulerRepository, SchedulerRepository>();
builder.Services.AddTransient<IUserRepository, UserRepository>();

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

app.UseHttpsRedirection();

app.UseStaticFiles();
app.UseAntiforgery();

app.MapRazorComponents<App>()
    .AddInteractiveServerRenderMode();

app.Run();
