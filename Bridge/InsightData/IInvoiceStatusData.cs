using Bridge.Models;
using Bridge.Models.Scheduler;
using Insight.Database;

namespace Bridge.InsightData
{
    public interface IIInvoiceStatusData
    {
        #region Create
        [Sql("InvoiceStatus_Create")]
        Task<InvoiceStatus> CreateInvoiceStatus(InvoiceStatus invoiceStatus);
        #endregion

        #region Read
        [Sql("InvoiceStatus_Read_All")]
        Task<List<InvoiceStatus>> GetAllInvoiceStatuses();
        #endregion

        #region Update
        [Sql("InvoiceStatus_Update")]
        Task<InvoiceStatus> UpdateInvoiceStatus(InvoiceStatus invoiceStatus);
        #endregion

        #region Delete
        [Sql("InvoiceStatus_Delete")]
        Task<InvoiceStatus> DeleteInvoiceStatus(int invoiceStatusId);
        #endregion
    }
}
