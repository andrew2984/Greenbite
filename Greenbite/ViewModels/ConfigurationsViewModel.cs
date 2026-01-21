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
            { ConfigurationsStatic.Users.Parameter, typeof(UsersConfig) },
            { ConfigurationsStatic.SchedulerCells.Parameter, typeof(SchedulerCellsConfig) },
            { ConfigurationsStatic.WorkPatterns.Parameter, typeof(WorkPatternsConfig) }
        };
    }
}
