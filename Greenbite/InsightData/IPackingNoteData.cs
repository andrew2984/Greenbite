using Bridge.Models.Scheduler;
using Bridge.Models;
using Insight.Database;

namespace Bridge.InsightData
{
    public interface IPackingNoteData
    {
        #region Create
        [Sql("PackingNote_Create")]
        [Recordset(typeof(PackingNote), typeof(string), GroupBy = "TENumber", Into = "TENumbers", IsParentAndChild = true)]
        Task<PackingNote> CreatePackingNote(PackingNote request);
        #endregion

        #region Read
        [Sql("PackingNote_Read_All")]
        [Recordset(typeof(PackingNote), typeof(string), GroupBy = "TENumber", Into = "TENumbers", IsParentAndChild = true)]
        Task<List<PackingNote>> GetAllPackingNotes();
        #endregion
    }
}
