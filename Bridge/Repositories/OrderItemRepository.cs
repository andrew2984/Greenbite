using Bridge.InsightData;
using Bridge.Models;
using Bridge.Models.Orders;
using Bridge.Repositories.Contracts;

namespace Bridge.Repositories
{
    public class OrdersRepository(IOrdersData data) : IOrdersRepository
    {
        public async Task CreateOrderItem(OrderItem orderItem) => await data.CreateOrderItem(orderItem);

        public async Task CreateOrderInProgress(OrderInProgress quote) => await data.CreateOrderInProgress(quote);

        public async Task DeleteOrderItem(int id) => await data.DeleteOrderItem(id);
        public async Task DeleteOrderInProgress(OrderInProgress quote) => await data.DeleteOrderInProgress(quote);

        public async Task<List<OrderItem>> GetAllOrderItems() => await data.GetAllOrderItems();

        public async Task<List<OrderInProgress>> GetAllOrdersInProgress() => await data.GetAllOrdersInProgress();

        public async Task<List<OrderItem>> GetOrderItemsByDate(DateTime dateSent) => await data.GetOrderItemsByDate(dateSent);

        public async Task UpdateOrderItem(OrderItem orderItem) => await data.UpdateOrderItem(orderItem);

        public async Task UpdateOrderInProgress(OrderInProgress orderInProgress) => await data.UpdateOrderInProgress(orderInProgress);

    }
}
