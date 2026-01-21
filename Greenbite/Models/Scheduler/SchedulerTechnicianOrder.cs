namespace Bridge.Models.Scheduler
{
    public class SchedulerTechnicianOrder
    {
        public int SchedulerTechnicianOrderId { get; set; }
        public int UserId { get; set; }
        public string TechnicianOrderCSV { get; set; }
    }
}
