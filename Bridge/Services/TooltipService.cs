using Bridge.Models.UI;
using Microsoft.AspNetCore.Components.Web;
using MudBlazor;

namespace Bridge.Services
{
    public class TooltipService
    {
        private CancellationTokenSource cancellationTokenTooltip;

        public string Style = string.Empty;
        public string RootStyle = string.Empty;
        public Placement Placement = Placement.End;
        public string Text = string.Empty;
        public bool Visible = false;

        public Action? TooltipChanged;

        public async Task ReadyTooltip(Task<TooltipProperties> executionProps)
        {
            Visible = false;

            if (cancellationTokenTooltip == null) cancellationTokenTooltip = new CancellationTokenSource();
            try
            {
                int executionDelay = 200;
                int visibilityDelay = 400;

                // Wait 200 ms first and cancel if mouse has left
                await Task.Delay(executionDelay, cancellationTokenTooltip.Token);

                // Cancel again if mouse leaves in within 400 ms
                var delay = Task.Delay(visibilityDelay, cancellationTokenTooltip.Token);

                executionProps.Start();
                var newProps = await executionProps.WaitAsync(cancellationTokenTooltip.Token);

                Placement = newProps.Placement;
                Style = newProps.Style;
                Text = newProps.Text;
                RootStyle = newProps.RootStyle;

                // Wait remaining time
                await delay.WaitAsync(cancellationTokenTooltip.Token);

                Visible = newProps.IsVisible;
            }
            catch (TaskCanceledException)
            {
                Visible = false;
            }
            finally
            {
                TooltipChanged?.Invoke();
            }
        }

        public void CancelTooltip()
        {
            // Cancel the previous tooltip token if it exists and create new
            if (cancellationTokenTooltip != null)
            {
                cancellationTokenTooltip.Cancel();
                cancellationTokenTooltip.Dispose();

                cancellationTokenTooltip = new CancellationTokenSource();
            }

            if (Visible)
            {
                Visible = false;
                TooltipChanged?.Invoke();
            }
        }

    }
}
