using Bridge.Components.Configurations;
using Bridge.Models;
using Bridge.Models.Static;
using Bridge.Repositories.Contracts;

namespace Bridge.ViewModels
{
    public class ConfigurationsViewModel
    {
        public string GetRouteName(string route) => ConfigurationsStatic.RouteNameDict[route];

        public readonly Dictionary<string, Type> ComponentMap = new Dictionary<string, Type>
        {
            { ConfigurationsStatic.Departments.Parameter, typeof(DepartmentsConfig) },
            { ConfigurationsStatic.Users.Parameter, typeof(UsersConfig) },
            { ConfigurationsStatic.Invoices.Parameter, typeof(InvoicesConfig) },
            { ConfigurationsStatic.TestHouses.Parameter, typeof(TestHousesConfig) },
            { ConfigurationsStatic.SchedulerCells.Parameter, typeof(SchedulerCellsConfig) },
            { ConfigurationsStatic.EmailTemplates.Parameter, typeof(EmailTemplatesConfig) },
            { ConfigurationsStatic.EquipmentCategories.Parameter, typeof(EquipmentCategoriesConfig) },
            { ConfigurationsStatic.Manufacturers.Parameter, typeof(ManufacturersConfig) },
            { ConfigurationsStatic.SubcontractAuthorisation.Parameter, typeof(SubcontractAuthorisationConfig) },
            { ConfigurationsStatic.WorkPatterns.Parameter, typeof(WorkPatternsConfig) }
        };
    }
}
