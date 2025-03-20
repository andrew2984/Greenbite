using Bridge.Models;
using Bridge.Models.Scheduler;
using Insight.Database;

namespace Bridge.InsightData
{
    public interface IOrdersData
    {
        #region Create
        [Sql("Order_Create")]
        Task<int> CreateOrderItem(OrderItem orderItem);
        #endregion

        #region Read
        [Sql("Order_Read_All")]
        [Recordset(typeof(OrderItem), typeof(Department), typeof(TestHouse))]
        Task<List<OrderItem>> GetAllOrderItems();

        [Sql("Order_Read_ByDate")]
        [Recordset(typeof(OrderItem), typeof(Department), typeof(TestHouse))]
        Task<List<OrderItem>> GetOrderItemsByDate(DateTime dateSent);
        #endregion

        #region Update
        [Sql("Order_Update")]
        Task<List<OrderItem>> UpdateOrderItem(OrderItem orderItem);
        #endregion

        #region Delete
        [Sql("Order_Delete")]
        Task DeleteOrderItem(int orderItemId);
        #endregion
    }
}
