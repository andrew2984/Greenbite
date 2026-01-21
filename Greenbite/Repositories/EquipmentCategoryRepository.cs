using Bridge.Models.Scheduler;
using Bridge.Models;
using Bridge.Repositories.Contracts;
using Insight.Database;
using Microsoft.Data.SqlClient;
using Microsoft.VisualBasic;
using Bridge.InsightData.TEDatabase;

namespace Bridge.Repositories
{
    public class EquipmentCategoryRepository(IEquipmentCategoryData data) : IEquipmentCategoryRepository
    {
        public Task<List<EquipmentCategory>> GetAllEquipmentCategories() => data.GetAllEquipmentCategories();
    }
}
