using Bridge.Models.UI;
using System.Reflection;

namespace Bridge.Models.Static
{
    public static class LoggerStatic
    {
        public static UrlRouteParam Table = new("Table", "table");
        public static UrlRouteParam Diary = new("Diary", "diary");

        public static Dictionary<string, string> RouteNameDict =
            typeof(LoggerStatic)
            .GetFields(BindingFlags.Public | BindingFlags.Static)
            .Where(x => x.FieldType == typeof(UrlRouteParam))
            .ToDictionary(x => ((UrlRouteParam)x.GetValue(null)).Parameter, x => ((UrlRouteParam)x.GetValue(null)).DisplayName);
    }
}
