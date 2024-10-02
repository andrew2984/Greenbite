using Bridge.Models.Static;
using Microsoft.AspNetCore.Components;

namespace Bridge.Services
{
    public class NavigationHelperService
    {
        public string LastSelectedSector { get; set; }
        
        private NavigationManager navigationManager;

        public NavigationHelperService(NavigationManager navigationManager) 
        {
            LastSelectedSector = ConfigurationsStatic.Departments;
            this.navigationManager = navigationManager;
        }

        public string GetConfigURL(string sector) =>
            PageRouteStatic.ConfigurationsSections.Replace("{SelectedSector}", sector);

        public bool IsOnPage(string href) =>
            navigationManager.ToBaseRelativePath(navigationManager.Uri).StartsWith(href);
    }
}
