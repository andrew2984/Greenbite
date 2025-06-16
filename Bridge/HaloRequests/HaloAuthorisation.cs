using Microsoft.AspNetCore.Components;
using Microsoft.JSInterop;
using static System.Net.WebRequestMethods;

namespace Bridge.HaloRequests
{
    public class HaloAuthorisation
    {
        private NavigationManager _navManager;
        private string haloAuth;
        private string tenant;
        private string clientId;
        private string responseType;
        private string scope;
        private string redirect;

        public HaloAuthorisation(IConfiguration config, NavigationManager navManager)
        {
            _navManager = navManager;

            haloAuth = config["HaloAPISettings:AuthorisationURI"];
            tenant = config["HaloAPISettings:Tenant"];
            clientId = config["HaloAPISettings:ClientID"];
            responseType = config["HaloAPISettings:ResponseType"];
            scope = config["HaloAPISettings:Scope"];
            redirect = config["HaloAPISettings:Redirect"];
        }

        public async Task AuthenticateUser(IJSRuntime jsRuntime, NavigationManager navManager)
        {
            string url = AssembleURL(navManager.BaseUri);
            await jsRuntime.InvokeVoidAsync("OpenHaloAuth", url);
        }

        private string AssembleURL(string uri) =>
            $"{haloAuth}?tenant={tenant}&client_id={clientId}&response_type={responseType}&scope={scope}&redirect_uri={uri}{redirect}";
    }
}
