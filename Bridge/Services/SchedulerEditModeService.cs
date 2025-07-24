using Bridge.Models;

namespace Bridge.Services
{
    public class SchedulerEditModeService
    {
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
        }

        public User? GetCurrentEditingUser()
        { 
            return currentEditingUser; 
        }

        public void UserDisconnected(object? sender, EventArgs e)
        {
            var dict = onlineService.GetConnectUserDict();

            // If current editing user is no longer connected
            if (!dict.Any(x => MatchesCurrentEditingUser(x.Value)))
            {
                currentEditingUser = null;
            }
        }

        public bool MatchesCurrentEditingUser(User? user)
        {
            var match = user?.UserId == currentEditingUser?.UserId;

            return match;
        }
    }
}
