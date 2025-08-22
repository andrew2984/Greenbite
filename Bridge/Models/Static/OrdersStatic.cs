using Bridge.Models.UI;
using System.Reflection;

namespace Bridge.Models.Static
{
    public static class OrdersStatic
    {
        public static UrlRouteParam History = new("History", "history");
        public static UrlRouteParam OrdersInProgress = new("In Progress", "orders-in-progress");
        //public static UrlRouteParam PendingPurchaseOrders = new("Pending Purchase Orders", "pending-purchase-orders");

        public static Dictionary<string, string> RouteNameDict =
            typeof(OrdersStatic)
            .GetFields(BindingFlags.Public | BindingFlags.Static)
            .Where(x => x.FieldType == typeof(UrlRouteParam))
            .ToDictionary(x => ((UrlRouteParam)x.GetValue(null)).Parameter, x => ((UrlRouteParam)x.GetValue(null)).DisplayName);
    }
}
