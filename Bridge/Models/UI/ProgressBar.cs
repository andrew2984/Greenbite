using MudBlazor;

namespace Bridge.Models.UI
{
    public class ProgressBar
    {
        public float Progress { get; set; }
        public Color Colour { get; set; }

        public ProgressBar(float progress, Color colour)
        {
            Progress = progress;
            Colour = colour;
        }
    }
}
