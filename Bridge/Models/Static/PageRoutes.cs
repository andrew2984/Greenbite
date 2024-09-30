using System.ComponentModel;

namespace Bridge.Models.Static
{
    // Button(s) on far right of bar
    public static class PageRouteStatic
    {
        public const string Configurations = "configurations";
        public const string ConfigurationsSections = "configurations/{SelectedSector}";
    }

    // Buttons on left of bar
    public static class PageRoutesMain
    {
        public const string Scheduler = "scheduler";
        public const string Workload = "workload";
        public const string Logger = "logger";
        public const string ISR = "isr";
        public const string Packing = "packing";
        public const string Orders = "orders";
        public const string StatusMonitor = "status-monitor";
        public const string FOR = "for";
    }
}
