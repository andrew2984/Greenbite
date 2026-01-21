using Bridge.Models.Scheduler;
using Bridge.Models;

namespace Bridge.Repositories.Contracts
{
    public interface IEquipmentCategoryRepository
    {
        public Task<List<EquipmentCategory>> GetAllEquipmentCategories();
    }
}
