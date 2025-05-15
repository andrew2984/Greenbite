using Bridge.Models.Scheduler;

namespace Bridge.Models
{
    public class Privilege
    {
        public int PrivilegeId { get; set; }
        public string PrivilegeName { get; set; }

        public override bool Equals(object? obj)
        {
            if (obj is Privilege privilege)
            {
                return privilege.PrivilegeId == PrivilegeId &&
                    privilege.PrivilegeName == PrivilegeName;
            }

            return false;
        }

        public override int GetHashCode()
        {
            return HashCode.Combine(PrivilegeId,
                PrivilegeName);
        }
    }
}
