using Bridge.Models;
using System.Collections;
using System.DirectoryServices;
using System.DirectoryServices.ActiveDirectory;

namespace Bridge.Services
{
    public class ActiveDirectoryService
    {
        public string userPrincipalName { get; set; }
        public string email { get; set; }
        public string manager { get; set; }
        public string department { get; set; }
        public string samAccountName { get; set; }
        public string domain { get; set; }
        public string displayName { get; set; }
        public string name { get; set; }
        public string telephone { get; set; }
        public string mobile { get; set; }

        private string managerDN;
        private string distinguishedName;
        public string CurrentActiveDirectorySite { get; internal set; }

        //public bool IsAuthenticated { get => IsCurrentUserAuthenticated(); }

        private Hashtable searchedGroups = new Hashtable();
        private Hashtable searchedDNtoUPNS = new Hashtable();
        public string AdSearchPath { get; internal set; }
        private DirectorySearcher directorySearcher;

        public ADUser? GetActiveDirectoryUser(string username)
        {
            using (DirectorySearcher searcher = GetADSearcher())
            {
                string upn = ConvertCurrentUserToUserPrincipalName(username);

                searcher.Filter = string.Format("(&(objectCategory=person)(userPrincipalName={0}))", upn);
                searcher.PropertiesToLoad.Add("mail");
                searcher.PropertiesToLoad.Add("department");
                searcher.PropertiesToLoad.Add("manager");
                searcher.PropertiesToLoad.Add("displayName");
                searcher.PropertiesToLoad.Add("userPrincipalName");
                searcher.PropertiesToLoad.Add("samAccountName");
                searcher.PropertiesToLoad.Add("distinguishedName");
                searcher.PropertiesToLoad.Add("telephoneNumber");
                searcher.PropertiesToLoad.Add("mobile");

                SearchResult Result = searcher.FindOne();

                if (Result != null)
                {
                    DirectoryEntry user = Result.GetDirectoryEntry();

                    email = user.Properties["mail"].Value?.ToString() ?? "";
                    department = user.Properties["department"].Value?.ToString() ?? "";
                    manager = null;
                    managerDN = user.Properties["manager"].Value?.ToString() ?? "";
                    displayName = user.Properties["displayname"].Value?.ToString() ?? "";
                    userPrincipalName = user.Properties["userprincipalname"].Value?.ToString() ?? "";
                    samAccountName = user.Properties["samaccountname"].Value?.ToString() ?? "";
                    name = DisplayNameToFriendlyName(user.Properties["displayname"].Value?.ToString() ?? "");
                    distinguishedName = user.Properties["distinguishedName"].Value?.ToString() ?? "";
                    telephone = user.Properties["telephoneNumber"].Value?.ToString() ?? "";
                    mobile = user.Properties["mobile"].Value?.ToString() ?? "";

                    string[] split = userPrincipalName.Split("@");
                    domain = split[1].ToLower();

                    //add user dn/upn to hash lookup
                    if (!searchedDNtoUPNS.ContainsKey(distinguishedName))
                    {
                        searchedDNtoUPNS.Add(distinguishedName, userPrincipalName);
                    }

                    //update manager
                    manager = GetUPN(managerDN);

                    ADUser adUser = new ADUser()
                    {
                        Email = email,
                        Department = department,
                        Manager = manager,
                        DisplayName = displayName,
                        UserPrincipalName = userPrincipalName,
                        SamAccountName = samAccountName,
                        Name = name,
                        Telephone = telephone,
                        Mobile = mobile,
                        Domain = domain,
                    };

                    return adUser;
                }
            }

            return null;
        }

        internal string ConvertCurrentUserToUserPrincipalName(string currentUser)
        {
            string returnStr = currentUser;

            if (!string.IsNullOrWhiteSpace(currentUser))
            {
                string[] ADLoginNameArr;
                string samAccountName;
                string DomainName;

                ADLoginNameArr = currentUser.Split(new char[] { '\\' });
                DomainName = ADLoginNameArr[0];
                samAccountName = ADLoginNameArr[1];

                returnStr = string.Format("{0}@{1}.itgr.net", samAccountName, DomainName).ToLower();
            }
            else
            {
                throw new ArgumentNullException(nameof(currentUser));
            }

            return returnStr;
        }

        internal string DNtoUPN(string dn)
        {
            string returnUPN = null;

            if (!string.IsNullOrWhiteSpace(dn))
            {
                try
                {
                    using (DirectorySearcher searcher = GetADSearcher())
                    {
                        searcher.Filter = string.Format("(&(objectCategory=person)(distinguishedName={0}))", dn);
                        searcher.PropertiesToLoad.Add("userPrincipalName");

                        SearchResult Result = searcher.FindOne();

                        if (Result != null)
                        {
                            DirectoryEntry user = Result.GetDirectoryEntry();
                            returnUPN = user.Properties["userprincipalname"].Value.ToString();
                        }

                    }
                }
                catch (Exception)
                {
                    throw new Exception($"Failed to fetch UPN for DN {dn}. Check domain connection");
                }
            }
            else
            {
                throw new ArgumentNullException(nameof(dn));
            }

            return returnUPN;
        }

        private string GetUPN(string dn)
        {
            string returnUPN = "";

            if (!searchedDNtoUPNS.ContainsKey(dn))
            {
                string upn = DNtoUPN(dn);
                returnUPN = upn;
                searchedDNtoUPNS.Add(dn, upn);
            }
            else
            {
                returnUPN = searchedDNtoUPNS[dn].ToString();
            }

            return returnUPN;
        }

        internal string DisplayNameToFriendlyName(string displayName)
        {
            string returnStr = displayName;

            if (!string.IsNullOrWhiteSpace(returnStr) && returnStr.IndexOf(",") != -1)
            {
                string[] displayNameArr;
                displayNameArr = returnStr.Split(new char[] { ',' });
                returnStr = string.Format("{0} {1}", displayNameArr[1], displayNameArr[0]);
            }

            return returnStr.Trim();
        }

        public DirectorySearcher GetADSearcher()
        {
            try
            {
                if (directorySearcher == null)
                {
                    using (Forest currentForest = Forest.GetCurrentForest())
                    {
                        if (string.IsNullOrWhiteSpace(CurrentActiveDirectorySite))
                        {
                            ActiveDirectorySite activeDirectorySite = ActiveDirectorySite.GetComputerSite();
                            CurrentActiveDirectorySite = activeDirectorySite.Name;
                        }

                        //try to use a local DC for the global catalog - faster
                        if (string.IsNullOrWhiteSpace(CurrentActiveDirectorySite))
                        {
                            using (GlobalCatalog globalCatalog = currentForest.FindGlobalCatalog(CurrentActiveDirectorySite))
                            {
                                directorySearcher = globalCatalog.GetDirectorySearcher();
                            }
                        }
                        else
                        {
                            using (GlobalCatalog globalCatalog = currentForest.FindGlobalCatalog())
                            {
                                directorySearcher = globalCatalog.GetDirectorySearcher();
                            }
                        }

                        return directorySearcher;
                    }
                }
                else
                {
                    return directorySearcher;
                }
            }
            catch (Exception)
            {
                throw new Exception("Failed to connect to AD. Check network connection");
            }
        }
    }
}
