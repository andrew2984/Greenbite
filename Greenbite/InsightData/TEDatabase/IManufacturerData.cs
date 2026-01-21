using Bridge.Models;
using Bridge.Models.Scheduler;
using Bridge.Models.UI;
using Insight.Database;

namespace Bridge.InsightData.TEDatabase
{
    public interface IManufacturerData
    {
        #region Create
        #endregion

        #region Read
        [Sql("TEDb_Manufacturer_Read_All")]
        Task<List<Manufacturer>> GetAllManufacturers();
        #endregion

        #region Update
        [Sql("TEDb_EquipmentInfo_Update_Location")]
        Task<int> UpdateEquipmentInfoLocation(IEnumerable<int> teNumberList, int areaId);
        #endregion

        #region Delete
        #endregion
    }
}
