using Bridge.Models;
using Bridge.Repositories.Contracts;
using Microsoft.AspNetCore.Components.Authorization;
using System.Security.Claims;
using System.Security.Principal;
using System.Threading.Tasks;

namespace Bridge.Services
{
    public interface IAuthorisationService
    {
        public Task<bool> IsAuthorized();
        public Task<string?> GetUsername();
        public Task<WindowsIdentity?> GetWindowsIdentity();
        public Task<string> GetDisplayName();
        public Task<User?> GetCurrentUser();
        public Task<bool> QueryUserHasRole(int role);
        public Task<bool> QueryUserHasOneOfRoles(List<int> roles);
        public Task<bool> QueryUserHasGivenRoles(List<int> roles);
        public Task SwitchUser();
    }

    public class AuthorisationService : IAuthorisationService
    {
        private ClaimsPrincipal? _userClaim;
        private User? _user;
        private readonly IUserRepository repo;
        private Task _initializing { get; set; }
        private User _guest;

        public AuthorisationService(AuthenticationStateProvider asp, IUserRepository repo)
        {
            this.repo = repo;
            _initializing = Initialize(asp);
        }

        private async Task Initialize(AuthenticationStateProvider asp)
        {
            _guest = await repo.GetUserByUsername("guest");
            _userClaim = (await asp.GetAuthenticationStateAsync()).User;
            var userPrincipleName = _userClaim.FindFirst(ClaimTypes.Name)?.Value;
            if (userPrincipleName is null)
            {
                _user = _guest;
                return;
            }

            var user = await repo.GetUserByUsername(userPrincipleName);

            if (user is null)
            {
                _user = _guest;
                return;
            }

            _user = user;
        }

        public async Task<WindowsIdentity?> GetWindowsIdentity()
        {
            await _initializing;

            var identity = (WindowsIdentity?)_userClaim?.Identity;

            return identity;
        }

        public string GetWindowsUserPrincipleName()
        {
            var userPrincipleName = _userClaim?.FindFirst(ClaimTypes.Name)?.Value;
            
            return userPrincipleName ?? string.Empty;
        }

        public async Task<User?> GetCurrentUser()
        {
            await _initializing;
            return _user;
        }

        public async Task<string?> GetUsername()
        {
            await _initializing;
            return _userClaim?.FindFirst(ClaimTypes.Name)?.Value;
        }

        public async Task<bool> QueryUserHasRole(int roleId)
        {
            await _initializing;
            if (_user is null) return false;
            return _user.Privileges.Any(x => x.PrivilegeId == roleId);
        }

        public async Task<bool> QueryUserHasOneOfRoles(List<int> roleIds)
        {
            await _initializing;
            foreach (var role in roleIds)
            {
                if (await QueryUserHasRole(role))
                {
                    return true;
                }
            }
            return false;
        }

        public async Task<bool> QueryUserHasGivenRoles(List<int> roleIds)
        {
            await _initializing;
            foreach (var role in roleIds)
            {
                bool hasRole = await QueryUserHasRole(role);
                if (!hasRole)
                {
                    return false;
                }
            }
            return true;
        }

        public async Task<bool> IsAuthorized()
        {
            await _initializing;
            return _user is not null;
        }

        public async Task<string> GetDisplayName()
        {
            await _initializing;
            return _userClaim?.Identity?.Name ?? "Unknown user";
        }

        public async Task SwitchUser()
        {
            var users = await repo.GetAllUsers();

            var user = users.First();

            _user = user;
        }
    }
}
