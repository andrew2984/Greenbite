using Bridge.Models.Scheduler;

namespace Bridge.Components.Interfaces
{
    public interface IScheduleDragDrop
    {
        public Task HandleDragEnter(int destinationEmployeeId, float destinationStartHour);
        //public Task HandleDragLeave(int destinationEmployeeId, float destinationStartHour);
        public Task HandleDrop(int destinationEmployeeId, float destinationStartHour);
    }
}
