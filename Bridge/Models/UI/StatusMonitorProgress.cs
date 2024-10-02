using MudBlazor;

namespace Bridge.Models.UI
{
    public class StatusMonitorProgress
    {
        public float Progress { get; set; }
        public Color Colour { get; set; }

        public StatusMonitorProgress(float progress, Color colour)
        {
            Progress = progress;
            Colour = colour;
        }
    }
}
