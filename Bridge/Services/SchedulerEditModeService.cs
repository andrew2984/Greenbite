using Bridge.Models;

namespace Bridge.Services
{
    public class SchedulerEditModeService
    {
        public event EventHandler EditModeEndedEvent;

        private User? currentEditingUser;
        private IUserOnlineService onlineService;

        public SchedulerEditModeService(IUserOnlineService onlineService)
        {
            this.onlineService = onlineService;

            onlineService.SubscribeToDisconnect(UserDisconnected);
        }

        public void SetCurrentEditingUser(User? user)
        {
            if (currentEditingUser is null)
            {
                currentEditingUser = user;
            }
        }

        public void RemoveCurrentEditingUser()
        {
            currentEditingUser = null;

            EditModeEndedEvent?.Invoke(null, null);
        }

        public User? GetCurrentEditingUser()
        { 
            return currentEditingUser; 
        }

        public void UserDisconnected(object? sender, EventArgs e)
        {
            var dict = onlineService.GetConnectUserDict();

            // If current editing user is no longer connected
            if (currentEditingUser != null && !dict.Any(x => MatchesCurrentEditingUser(x.Value)))
            {
                RemoveCurrentEditingUser();
            }
        }

        public bool MatchesCurrentEditingUser(User? user)
        {
            if (currentEditingUser is null)
                return false;

            var match = user?.UserId == currentEditingUser?.UserId;

            return match;
        }

        public void SubscribeToEditModeEnded(EventHandler handler)
        {
            EditModeEndedEvent += handler;
        }

        public void UnsubscribeToEditModeEnded(EventHandler handler)
        {
            EditModeEndedEvent -= handler;
        }
    }
}
