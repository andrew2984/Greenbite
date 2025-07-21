using System.Collections.Concurrent;

namespace Bridge.Services
{
    public class LoadingOverlayService
    {
        public bool IsLoading = false;
        public bool IsPaused = false;
        public Action? InvokeShowLoadOverlay;
        public Action? InvokeHideLoadOverlay;
        
        private Guid defaultGuid = Guid.Empty;
        private ConcurrentDictionary<Guid, DateTime> loadingTokenDict = new ConcurrentDictionary<Guid, DateTime>();
        private Task pruneLoop;
        private int milliSecDelay = 4000;

        public Action? SetIsLoad;

        private DateTime GetNewExpiry() => DateTime.UtcNow.AddSeconds(4);

        private async Task Show(Guid token, DateTime expiryTime)
        {
            var success = loadingTokenDict.TryAdd(token, expiryTime);

            if (success)
            {
                InvokeShowLoadOverlay?.Invoke();

                if (pruneLoop is null)
                {
                    await InitiatePruneLoop();
                }
                else if (pruneLoop.IsCompleted && loadingTokenDict.Count > 0)
                {
                    pruneLoop.Start();
                }
            }
            else
            {
                loadingTokenDict[token] = GetNewExpiry();
            }
        }

        public async Task DefaultShow()
        {
            await Show(defaultGuid, GetNewExpiry());
        }

        public async Task PauseHide()
        {
            if (loadingTokenDict.Count > 0 &&
                InvokeHideLoadOverlay != null)
            {
                IsPaused = true;
                InvokeHideLoadOverlay.Invoke();
            }
        }

        public async Task ResumeShow()
        {
            if (loadingTokenDict.Count > 0 &&
                InvokeShowLoadOverlay != null)
            {
                var keys = loadingTokenDict.Keys;
                for (int i = 0; i < loadingTokenDict.Count; i++)
                {
                    var currKey = keys.ElementAt(i);
                    var newExpiry = GetNewExpiry();
                    loadingTokenDict[currKey] = newExpiry;
                }

                IsPaused = false;
                InvokeShowLoadOverlay.Invoke();
            }
        }

        private async Task TryHide(Guid token)
        {
            loadingTokenDict.Remove(token, out DateTime output);

            if (loadingTokenDict.Count == 0 &&
                InvokeHideLoadOverlay != null)
            {
                InvokeHideLoadOverlay.Invoke();
            }
        }

        public async Task DefaultHide()
        {
            await TryHide(defaultGuid);
        }

        public async Task RunWithLoading(Func<Task> operation)
        {
            Guid token = Guid.NewGuid();
            DateTime expiryTime = GetNewExpiry();

            try
            {
                await Show(token, expiryTime);
                await operation();
            }
            finally
            {
                await TryHide(token);
            }
        }

        private async Task InitiatePruneLoop()
        {
            pruneLoop = new Task(async () =>
            {
                do
                {
                    await Task.Delay(milliSecDelay);

                    if (!IsPaused)
                    {
                        var expiredPair = loadingTokenDict.Where(x => x.Value > DateTime.UtcNow);

                        foreach (var pair in expiredPair)
                        {
                            Guid token = pair.Key;
                            loadingTokenDict.Remove(token, out DateTime output);
                        }
                    }
                }
                while (loadingTokenDict.Count > 0);
            });
        }
    }
}
