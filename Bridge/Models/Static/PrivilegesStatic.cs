using Microsoft.IdentityModel.Tokens;

namespace Bridge.Models.Static
{
    public static class PrivilegesStatic
    {
        // This is to add intellisense on top of the [dbo].[Privilege] table primary key
        public const int SubcontractAuthorised = 1;
        public const int Manager = 1002;
        public const int Technician = 1003;
        public const int TE_Db_Write_GeneralInformation = 2004;
        public const int TE_Db_Write_CalibrationInformation = 2005;
        public const int TE_Db_Write_FinancialInformation = 2006;
        public const int CommissioningApprover = 2007;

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
