using Bridge.Models.Static;

namespace Bridge.Services
{
    public class NavigationHelperService
    {
        public string LastSelectedSector { get; set; }

        public NavigationHelperService() 
        {
            LastSelectedSector = ConfigurationsStatic.Invoices;
        }

        public string GetConfigURL(string sector) =>
            PageRouteStatic.ConfigurationsSections.Replace("{SelectedSector}", sector);
    }
}
