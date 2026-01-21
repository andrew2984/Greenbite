using Bridge.InsightData;
using Bridge.Models;
using Bridge.Repositories.Contracts;

namespace Bridge.Repositories
{
    public class InvoiceStatusRepository(IIInvoiceStatusData data) : IInvoiceStatusRepository
    {
        public async Task CreateInvoiceStatus(InvoiceStatus invoiceStatus) => await data.CreateInvoiceStatus(invoiceStatus);

        public async Task DeleteInvoiceStatus(int id) => await data.DeleteInvoiceStatus(id);

        public async Task<List<InvoiceStatus>> GetAllInvoiceStatuses() => await data.GetAllInvoiceStatuses();

        public async Task UpdateInvoiceStatus(InvoiceStatus invoiceStatus) => await data.UpdateInvoiceStatus(invoiceStatus);
    }
}
