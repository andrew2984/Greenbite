using Bridge.Models.Scheduler;
using Bridge.Models;

namespace Bridge.Repositories.Contracts
{
    public interface IAreasRepository
    {
        public Task<List<Area>> GetAllAreas();
        public Task UpdateEquipmentInfoLocation(IEnumerable<int> teNumberList, int areaId);
    }
}
