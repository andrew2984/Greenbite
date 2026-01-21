using Microsoft.AspNetCore.Components.Web;
using MudBlazor;

namespace Bridge.Models.UI
{
    public class TooltipProperties
    {
        public string Style { get; set; }
        public string RootStyle;
        public bool IsVisible;
        public string Text;
        public Placement Placement;

        public TooltipProperties(string style, string rootStyle, bool isVisible, string text, Placement placement) 
        {
            Style = style;
            RootStyle = rootStyle;
            IsVisible = isVisible;
            Text = text;
            Placement = placement;
        }

        public static string GetLocationStyle(MouseEventArgs e)
        {
            var style = $"left: {e.PageX}px; top: {e.PageY}px;";

            return style;
        }
    }
}
