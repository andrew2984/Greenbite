using Bridge.Models.Scheduler;
using Bridge.Models;
using Bridge.Repositories.Contracts;
using Insight.Database;
using Microsoft.Data.SqlClient;
using Microsoft.VisualBasic;
using Bridge.InsightData.TEDatabase;

namespace Bridge.Repositories
{
    public class AreaRepository(IAreaData data) : IAreasRepository
    {
        public Task<List<Area>> GetAllAreas() => data.GetAllAreas();
        public Task UpdateEquipmentInfoLocation(IEnumerable<int> teNumberList, int areaId) => data.UpdateEquipmentInfoLocation(teNumberList, areaId);
    }
}
