using System.Collections.Concurrent;

namespace Bridge.Services
{
    public class LoadingOverlayService
    {
        private ConcurrentDictionary<Guid, DateTime> loadingTokenDict = new ConcurrentDictionary<Guid, DateTime>();
        private Task pruneLoop;

        public Action? SetIsLoad;

        private async Task Show(Guid token, DateTime expiryTime)
        {
            loadingTokenDict.TryAdd(token, expiryTime);

            if (pruneLoop is null)
            {
                await InitiatePruneLoop();
            }
            else if (pruneLoop.IsCompleted && loadingTokenDict.Count > 0)
            {
                pruneLoop.Start();
            }
        }

        private async Task TryHide(Guid token)
        {
            loadingTokenDict.Remove(token, out DateTime output);
        }

        public async Task RunWithLoading(Func<Task> operation)
        {
            Guid token = Guid.NewGuid();
            DateTime expiryTime = DateTime.UtcNow.AddSeconds(4);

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
            int milliSecDelay = 4000;

            pruneLoop = new Task(async () =>
            {
                do
                {
                    await Task.Delay(milliSecDelay);
                    var expiredPair = loadingTokenDict.Where(x => x.Value > DateTime.UtcNow);

                    foreach (var pair in expiredPair)
                    {
                        Guid token = pair.Key;
                        loadingTokenDict.Remove(token, out DateTime output);
                    }
                }
                while (loadingTokenDict.Count > 0);
            });
        }
    }
}
