using Bridge.Models.UI;
using Microsoft.Identity.Client;
using System.Reflection;

namespace Bridge.Models.Static
{
    public static class ConfigurationsStatic
    {
        public static UrlRouteParam Departments = new("Departments", "table");
        public static UrlRouteParam Users = new("Users", "users");
        public static UrlRouteParam Invoices = new("Invoices", "invoices");
        public static UrlRouteParam TestHouses = new("Test Houses", "test-houses");
        public static UrlRouteParam SchedulerCells = new("Scheduler Cells", "scheduler-cells");
        public static UrlRouteParam EmailTemplates = new("Email Templates", "email-templates");
        public static UrlRouteParam EquipmentCategories = new("Equipment Categories", "equipment-categories");
        public static UrlRouteParam SubcontractAuthorisation = new("Subcontract Authorisation", "subcontract-authorisation");
        public static UrlRouteParam Manufacturers = new("Manufacturers", "manufacturers");
        public static UrlRouteParam WorkPatterns = new("Work Patterns", "work-patterns");

        public static Dictionary<string, string> RouteNameDict =
            typeof(ConfigurationsStatic)
            .GetFields(BindingFlags.Public | BindingFlags.Static)
            .Where(x => x.FieldType == typeof(UrlRouteParam))
            .ToDictionary(x => ((UrlRouteParam)x.GetValue(null)).Parameter, x => ((UrlRouteParam)x.GetValue(null)).DisplayName);
    }
}
