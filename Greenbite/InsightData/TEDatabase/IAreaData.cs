using Bridge.Models;
using Bridge.Models.Scheduler;
using Bridge.Models.UI;
using Insight.Database;

namespace Bridge.InsightData.TEDatabase
{
    public interface IAreaData
    {
        #region Create
        #endregion

        #region Read
        [Sql("TEDb_Areas_Read_All")]
        Task<List<Area>> GetAllAreas();
        #endregion

        #region Update
        [Sql("TEDb_EquipmentInfo_Update_Location")]
        Task<int> UpdateEquipmentInfoLocation(IEnumerable<int> teNumberList, int areaId);
        #endregion

        #region Delete
        #endregion
    }
}
