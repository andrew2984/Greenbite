using Bridge.Models;

namespace Bridge.Repositories.Contracts
{
    public interface IOrdersRepository
    {
        //public Task CreateOrderItem(OrderItem orderItem);
        public Task CreateOrderItem(OrderItem orderItem);
        public Task<List<OrderItem>> GetAllOrderItems();
        public Task<List<OrderItem>> GetOrderItemsByDate(DateTime dateSent);
        public Task UpdateOrderItem(OrderItem orderItem);
        public Task DeleteOrderItem(int id);
    }
}
