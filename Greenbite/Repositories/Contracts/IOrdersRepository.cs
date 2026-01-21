using Bridge.Models;
using Bridge.Models.Orders;

namespace Bridge.Repositories.Contracts
{
    public interface IOrdersRepository
    {
        //public Task CreateOrderItem(OrderItem orderItem);
        public Task CreateOrderItem(OrderItem orderItem);
        public Task CreateOrderInProgress(OrderInProgress quote);
        public Task<List<OrderItem>> GetAllOrderItems();
        public Task<List<OrderInProgress>> GetAllOrdersInProgress();
        public Task<List<OrderItem>> GetOrderItemsByDate(DateTime dateSent);
        public Task UpdateOrderItem(OrderItem orderItem);
        public Task UpdateOrderInProgress(OrderInProgress orderInProgress);
        public Task DeleteOrderItem(int id);
        public Task DeleteOrderInProgress(OrderInProgress quote);
    }
}
