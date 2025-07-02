using Bridge.Models;
using Bridge.Models.Orders;

namespace Bridge.Repositories.Contracts
{
    public interface IOrdersRepository
    {
        //public Task CreateOrderItem(OrderItem orderItem);
        public Task CreateOrderItem(OrderItem orderItem);
        public Task CreatePendingQuote(OrderPendingQuote quote);
        public Task<List<OrderItem>> GetAllOrderItems();
        public Task<List<OrderPendingQuote>> GetAllPendingQuotes();
        public Task<List<OrderItem>> GetOrderItemsByDate(DateTime dateSent);
        public Task UpdateOrderItem(OrderItem orderItem);
        public Task DeleteOrderItem(int id);
        public Task DeletePendingQuote(OrderPendingQuote quote);
    }
}
