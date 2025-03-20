namespace Bridge.Models.UI
{
    public class UrlRouteParam
    {
        public string DisplayName { get; set; }
        public string Parameter { get; set; }

        public UrlRouteParam(string displayName, string parameter)
        {
            DisplayName = displayName;
            Parameter = parameter;
        }
    }
}
