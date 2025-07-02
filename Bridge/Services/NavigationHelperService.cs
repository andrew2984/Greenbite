using Bridge.Models.Static;
using Microsoft.AspNetCore.Components;

namespace Bridge.Services
{
    public class NavigationHelperService
    {
        public string LastSelectedSector { get; set; }
        public string LastSelectedLoggerMode { get; set; }
        public string LastSelectedOrderTab { get; set; }
        public string LastSelectedLabelTab { get; set; }
        public string LastSelectedSchedulerView { get; set; }
        
        private NavigationManager navigationManager;

        public NavigationHelperService(NavigationManager navigationManager) 
        {
            LastSelectedSector = ConfigurationsStatic.Departments.Parameter;
            this.navigationManager = navigationManager;
        }

        public string GetConfigURL(string sector) =>
            PageRouteConfigStatic.ConfigurationsSections.Replace("{SelectedSector}", sector);

        public string GetLoggerURL(string mode) =>
            PageRouteLoggerStatic.LoggerSections.Replace("{SelectedMode}", mode);

        public string GetOrdersURL(string tab) =>
            PageRouteOrdersStatic.OrdersSections.Replace("{SelectedOrdersTab}", tab);

        public string GetLabelsURL(string tab) =>
            PageRouteLabelsStatic.LabelsSections.Replace("{SelectedLabelsTab}", tab);

        public string GetSchedulerURL(string viewMode, string dateString) =>
            PageRouteSchedulerStatic.SchedulerSections.Replace("{SchedulerViewMode}", viewMode)
                .Replace("{SchedulerSelectedDate}", dateString);

        public bool IsOnPage(string href) =>
            navigationManager.ToBaseRelativePath(navigationManager.Uri).StartsWith(href);
    }
}
