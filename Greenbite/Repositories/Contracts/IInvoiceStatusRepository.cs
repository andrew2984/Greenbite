using Bridge.Models;

namespace Bridge.Repositories.Contracts
{
    public interface IInvoiceStatusRepository
    {
        public Task CreateInvoiceStatus(InvoiceStatus invoiceStatus);
        public Task<List<InvoiceStatus>> GetAllInvoiceStatuses();
        public Task UpdateInvoiceStatus(InvoiceStatus invoiceStatus);
        public Task DeleteInvoiceStatus(int id);
    }
}
