using Bridge.Models.Scheduler;
using Insight.Database;
using System.ComponentModel;

namespace Bridge.Models
{
    public class Privilege
    {
        [RecordId]
        public int PrivilegeId { get; set; }
        public string PrivilegeName { get; set; }
        [ParentRecordId]
        public int UserId { get; set; }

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
