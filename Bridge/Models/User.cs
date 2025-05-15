using Insight.Database;

namespace Bridge.Models
{
    public class User
    {
        [RecordId]
        public int UserId { get; set; }
        public string Username { get; set; }
        public string FirstName { get; set; }
        public string LastName { get; set; }
        public string FullName => $"{FirstName} {LastName}";
        public Role Role { get; set; }
        public int RoleId { get; set; }
        [ChildRecords]
        public List<Privilege> Privileges { get; set; }
    }
}
