using Bridge.Models.UI;
using System.Reflection;

namespace Bridge.Models.Static
{
    public static class LabelsStatic
    {
        public static UrlRouteParam Delivery = new("Delivery Label", "delivery");
        public static UrlRouteParam ClassOne = new("Class One", "class-one");
        public static UrlRouteParam ClassTwo = new("Class Two", "class-two");
        public static UrlRouteParam GeneralComments = new("General Comments", "general-comments");

        public static Dictionary<string, string> RouteNameDict =
            typeof(LabelsStatic)
            .GetFields(BindingFlags.Public | BindingFlags.Static)
            .Where(x => x.FieldType == typeof(UrlRouteParam))
            .ToDictionary(x => ((UrlRouteParam)x.GetValue(null)).Parameter, x => ((UrlRouteParam)x.GetValue(null)).DisplayName);
    }
}
