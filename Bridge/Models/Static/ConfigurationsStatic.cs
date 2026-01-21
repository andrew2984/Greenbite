using Bridge.Models.UI;
using Microsoft.Identity.Client;
using System.Reflection;

namespace Bridge.Models.Static
{
    public static class ConfigurationsStatic
    {
        public static UrlRouteParam Users = new("Users", "users");
        public static UrlRouteParam SchedulerCells = new("Scheduler Cells", "scheduler-cells");
        public static UrlRouteParam WorkPatterns = new("Work Patterns", "work-patterns");

        public static Dictionary<string, string> RouteNameDict =
            typeof(ConfigurationsStatic)
            .GetFields(BindingFlags.Public | BindingFlags.Static)
            .Where(x => x.FieldType == typeof(UrlRouteParam))
            .ToDictionary(x => ((UrlRouteParam)x.GetValue(null)).Parameter, x => ((UrlRouteParam)x.GetValue(null)).DisplayName);
    }
}
