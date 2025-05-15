using Microsoft.IdentityModel.Tokens;

namespace Bridge.Models.Static
{
    public static class PrivilegesStatic
    {
        // This is to add intellisense on top of the [dbo].[Privilege] table primary key
        public const int SubcontractAuthorised = 1;

        private static Dictionary<int, string> privilegesDictCache = new();
        public static string GetPrivilegeName(int roleId) => privilegesDictCache[roleId];

        public static Dictionary<int, string> GetPrivilegesDict()
        {
            if (privilegesDictCache.IsNullOrEmpty())
            {
                Dictionary<int, string> result = new();

                Type type = typeof(PrivilegesStatic);
                var properties = type.GetFields();

                foreach (var property in properties)
                {
                    if (property.FieldType == typeof(int))
                    {
                        result.Add((int)property.GetRawConstantValue(), property.Name);
                    }
                }

                privilegesDictCache = result;
            }

            return privilegesDictCache;
        }
    }
}
