using Bridge.Models;
using Bridge.Models.Scheduler;
using Bridge.Models.UI;
using Insight.Database;

namespace Bridge.InsightData.TEDatabase
{
    public interface IEquipmentCategoryData
    {
        #region Create
        #endregion

        #region Read
        [Sql("TEDb_EquipmentCategory_Read_All")]
        Task<List<EquipmentCategory>> GetAllEquipmentCategories();
        #endregion

        #region Update
        [Sql("TEDb_EquipmentInfo_Update_Location")]
        Task<int> UpdateEquipmentInfoLocation(IEnumerable<int> teNumberList, int areaId);
        #endregion

        #region Delete
        #endregion
    }
}
