using Bridge.Models;
using Bridge.Models.Scheduler;
using Insight.Database;

namespace Bridge.InsightData
{
    public interface ICustomScheduleCellData
    {
        #region Create
        [Sql("CustomScheduleCell_Create")]
        Task<CustomScheduleCell> CreateCustomScheduleCell(CustomScheduleCell request);
        #endregion

        #region Read
        [Sql("CustomScheduleCell_Read_All")]
        Task<List<CustomScheduleCell>> GetAllCustomScheduleCells();
        #endregion

        #region Update
        [Sql("CustomScheduleCell_Update")]
        Task<List<CustomScheduleCell>> UpdateCustomScheduleCell(CustomScheduleCell customScheduleCell);
        #endregion

        #region Delete
        [Sql("CustomScheduleCell_Delete")]
        Task DeleteCustomScheduleCell(int customScheduleCellId);
        #endregion
    }
}
