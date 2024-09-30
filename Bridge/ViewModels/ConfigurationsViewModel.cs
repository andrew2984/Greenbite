using Bridge.Components.Configurations;
using Bridge.Models;
using Bridge.Models.Static;
using Bridge.Repositories.Contracts;

namespace Bridge.ViewModels
{
    public class ConfigurationsViewModel
    {
        public readonly Dictionary<string, Type> ComponentMap = new Dictionary<string, Type>
        {
            { ConfigurationsStatic.Departments, typeof(DepartmentsConfig) },
            { ConfigurationsStatic.Users, typeof(UsersConfig) },
            { ConfigurationsStatic.Invoices, typeof(InvoicesConfig) },
            { ConfigurationsStatic.TestHouses, typeof(TestHousesConfig) },
        };
    }
}
