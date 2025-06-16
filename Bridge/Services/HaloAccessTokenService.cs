using Microsoft.AspNetCore.Components;
using Microsoft.JSInterop;
using System.Web;

namespace Bridge.Services
{
    public class HaloAccessTokenService
    {
        public Action? RefreshAccessToken;
        private string _accessToken = string.Empty;
        private DateTime _expiryTime;

        public async Task SetAccessToken(IJSRuntime jsRuntime, string url)
        {
            string accessTokenParameter = "access_token";
            _accessToken = HttpUtility.ParseQueryString(url).Get(accessTokenParameter);
            // Actual expiry time is 60 minutes - this allows refresh without submitting credentials again
            _expiryTime = DateTime.Now.AddMinutes(50);
            await jsRuntime.InvokeVoidAsync("writeCookie", "Halo_Access_Token", _accessToken, _expiryTime);
            await jsRuntime.InvokeVoidAsync("window.close");
        }

        public async Task<bool> HasAccessTaken(IJSRuntime jsRuntime)
        {
            string token = await GetAccessToken(jsRuntime);
            return !string.IsNullOrEmpty(token);
        }

        public async Task<string> GetAccessToken(IJSRuntime jsRuntime)
        {
            string token = string.IsNullOrEmpty(_accessToken) ?
                await jsRuntime.InvokeAsync<string>("readCookie", "Halo_Access_Token") :
                _accessToken;

            return token;
        }

    }
}
