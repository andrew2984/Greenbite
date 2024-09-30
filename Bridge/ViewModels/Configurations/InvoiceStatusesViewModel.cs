using Bridge.Models;
using Bridge.Repositories.Contracts;

namespace Bridge.ViewModels.Configurations
{
    public class InvoiceStatusesViewModel
    {
        IInvoiceStatusRepository repo;

        public InvoiceStatusesViewModel(IInvoiceStatusRepository repo)
        {
            this.repo = repo;
        }

        public async Task<List<InvoiceStatus>> GetInvoiceStatuses()
        {
            return await repo.GetAllInvoiceStatuses();
        }

        public async Task UpdateInvoiceStatus(InvoiceStatus invoiceStatus)
        {
            await repo.UpdateInvoiceStatus(invoiceStatus);
        }

        public async Task AddInvoiceStatus(InvoiceStatus invoiceStatus)
        {
            await repo.CreateInvoiceStatus(invoiceStatus);
        }

        public async Task DeleteInvoiceStatus(int id)
        {
            await repo.DeleteInvoiceStatus(id);
        }
    }
}
