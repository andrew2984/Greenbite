using Insight.Database;

namespace Bridge.Models
{
    public class OrderItem
    {
        [RecordId]
        public int OrderItemId { get; set; }
        public DateTime DateSent { get; set; }
        public int? DepartmentId { get; set; }
        public Department Department { get; set; }
        public decimal Price { get; set; }
        public int TestHouseId { get; set; }
        public TestHouse TestHouse { get; set; }
        public TestEquipment TestEquipment { get; set; }
        public int ScheduleItemId { get; set; }
    }
}
