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

        [Sql("PendingQuote_Create")]
        Task<int> CreatePendingQuote(OrderPendingQuote quote);
        #endregion

        #region Read
        [Sql("Order_Read_All")]
        [Recordset(typeof(OrderItem), typeof(Department), typeof(TestHouse))]
        Task<List<OrderItem>> GetAllOrderItems();

        [Sql("PendingQuote_Read_All")]
        [Recordset(0, typeof(OrderPendingQuote), typeof(TestHouse), Id = "PendingQuoteId")]
        [Recordset(1, typeof(ScheduleItem), IsChild = true, Into = "ScheduleItems", Id = "PendingQuoteId")]
        Task<List<OrderPendingQuote>> GetAllPendingQuotes();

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

        [Sql("PendingQuote_Delete")]
        Task DeletePendingQuote(OrderPendingQuote quote);
        #endregion
    }
}
