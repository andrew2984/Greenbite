using System.ComponentModel;

namespace Bridge.Models.Static
{
    // Button(s) on far right of bar
    public static class PageRouteConfigStatic
    {
        public const string Configurations = "configurations";
        public const string ConfigurationsSections = "configurations/{SelectedSector}";
    }

    public static class PageRouteLoggerStatic
    {
        public const string LoggerSections = "logger/{SelectedMode}";
        public const string LoggerTableLoggerItemId = "logger/{SelectedMode}/{SelectedLoggerItemId:int?}";
    }

    public static class PageRouteOrdersStatic
    {
        public const string OrdersSections = "orders/{SelectedOrdersTab}";
    }

    public static class PageRouteLabelsStatic
    {
        public const string LabelsSections = "labels/{SelectedLabelsTab}";
    }

    public static class PageRouteSchedulerStatic
    {
        public const string SchedulerSections = "scheduler/{SchedulerViewMode}/{SchedulerSelectedDate}";
    }

    public static class PageRouteAssetsStatic
    {
        public const string AssetsSections = "assets/{TENumber}";
    }

    public static class PageRouteCommissioningStatic
    {
        public const string CommissioningSections = "commissioning/{FormId}";
    }

    // Buttons on left of bar
    public static class PageRoutesMain
    {
        public const string Scheduler = "scheduler";
    }

    public static class PageRoutesHidden
    {
        public const string HaloRedirect = "halo-redirect";
    }
}
