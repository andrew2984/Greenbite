using Bridge.InsightData;
using Bridge.Models;
using Bridge.Models.Orders;
using Bridge.Repositories.Contracts;

namespace Bridge.Repositories
{
    public class OrdersRepository(IOrdersData data) : IOrdersRepository
    {
        public async Task CreateOrderItem(OrderItem orderItem) => await data.CreateOrderItem(orderItem);

        public async Task CreatePendingQuote(OrderPendingQuote quote) => await data.CreatePendingQuote(quote);

        public async Task DeleteOrderItem(int id) => await data.DeleteOrderItem(id);
        public async Task DeletePendingQuote(OrderPendingQuote quote) => await data.DeletePendingQuote(quote);

        public async Task<List<OrderItem>> GetAllOrderItems() => await data.GetAllOrderItems();

        public async Task<List<OrderPendingQuote>> GetAllPendingQuotes() => await data.GetAllPendingQuotes();

        public async Task<List<OrderItem>> GetOrderItemsByDate(DateTime dateSent) => await data.GetOrderItemsByDate(dateSent);

        public async Task UpdateOrderItem(OrderItem orderItem) => await data.UpdateOrderItem(orderItem);
    }
}
