using Bridge.Models;
using Bridge.Models.Orders;
using Bridge.Models.Scheduler;
using Insight.Database;

namespace Bridge.InsightData
{
    public interface IOrdersData
    {
        #region Create
        [Sql("Order_Create")]
        Task<int> CreateOrderItem(OrderItem orderItem);

        [Sql("OrderInProgress_Create")]
        Task<int> CreateOrderInProgress(OrderInProgress quote);
        #endregion

        #region Read
        [Sql("Order_Read_All")]
        [Recordset(typeof(OrderItem), typeof(Department), typeof(TestHouse))]
        Task<List<OrderItem>> GetAllOrderItems();

        [Sql("OrderInProgress_Read_All")]
        [Recordset(0, typeof(OrderInProgress), typeof(TestHouse), Id = "OrderInProgressId")]
        [Recordset(1, typeof(ScheduleItem), IsChild = true, Into = "ScheduleItems", Id = "OrderInProgressId")]
        Task<List<OrderInProgress>> GetAllOrdersInProgress();

        [Sql("Order_Read_ByDate")]
        [Recordset(typeof(OrderItem), typeof(Department), typeof(TestHouse))]
        Task<List<OrderItem>> GetOrderItemsByDate(DateTime dateSent);
        #endregion

        #region Update
        [Sql("Order_Update")]
        Task<List<OrderItem>> UpdateOrderItem(OrderItem orderItem);

        [Sql("OrderInProgress_Update")]
        Task<OrderInProgress> UpdateOrderInProgress(OrderInProgress orderInProgress);
        #endregion

        #region Delete
        [Sql("Order_Delete")]
        Task DeleteOrderItem(int orderItemId);

        [Sql("OrderInProgress_Delete")]
        Task DeleteOrderInProgress(OrderInProgress quote);
        #endregion
    }
}
