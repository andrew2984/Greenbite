using Microsoft.IdentityModel.Tokens;

namespace Bridge.Models.Static
{
    public static class RolesStatic
    {
        // This is to add intellisense on top of the [dbo].[Role] table primary key
        public const int Manager = 1;
        public const int Technician = 2;
        public const int Guest = 3;

        private static Dictionary<int, string> rolesDictCache = new();
        public static string GetRoleName(int roleId) => rolesDictCache[roleId];

        public static Dictionary<int, string> GetRolesDict()
        {
            if (rolesDictCache.IsNullOrEmpty())
            {
                Dictionary<int, string> result = new();

                Type type = typeof(RolesStatic);
                var properties = type.GetFields();

                foreach (var property in properties)
                {
                    if (property.FieldType == typeof(int))
                    {
                        result.Add((int)property.GetRawConstantValue(), property.Name);
                    }
                }

                rolesDictCache = result;
            }

            return rolesDictCache;
        }
    }
}
