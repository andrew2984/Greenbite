using Bridge.Models;
using Microsoft.AspNetCore.Components.Server.Circuits;
using System.Collections.Concurrent;

namespace Bridge.Services
{
    public interface IUserOnlineService
    {
        public void Connect(string circuitId, User? user);
        public void Disconnect(string circuitId);
        public void SubscribeToDisconnect(EventHandler handler);
        public bool IsUserConnected(int userId);
        public Dictionary<string, User?> GetConnectUserDict();
    }

    public class UserOnlineService : IUserOnlineService
    {
        public ConcurrentDictionary<string, User?> UsersByConnectionId { get; set; } =
            new ConcurrentDictionary<string, User?>();

        public event EventHandler UserDisconnected;

        public void Connect(string circuitId, User? user)
        {
            UsersByConnectionId[circuitId] = user;
        }

        public void Disconnect(string circuitId)
        {
            UsersByConnectionId.TryRemove(circuitId, out var circuitRemoved);
            UserDisconnected?.Invoke(this, EventArgs.Empty);
        }

        public void SubscribeToDisconnect(EventHandler handler)
        {
            UserDisconnected += handler;
        }

        public bool IsUserConnected(int userId)
        {
            var isConnected = UsersByConnectionId.Any(x => x.Value?.UserId == userId);
            return isConnected;
        }

        public Dictionary<string, User?> GetConnectUserDict()
        {
            return UsersByConnectionId.ToDictionary();
        }
    }
}
