using Bridge.Models.Scheduler;
using Bridge.Models;

namespace Bridge.Repositories.Contracts
{
    public interface IManufacturerRepository
    {
        public Task<List<Manufacturer>> GetAllManufacturers();
    }
}
