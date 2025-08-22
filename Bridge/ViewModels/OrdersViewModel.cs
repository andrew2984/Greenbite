using Bridge.Models.Scheduler;
using Bridge.Models;
using Bridge.Repositories.Contracts;
using Bridge.Models.UI;
using Bridge.Components.Logger;
using Bridge.Models.Static;
using Bridge.Components.Orders;
using Bridge.Models.Orders;
using AutoMapper;

namespace Bridge.ViewModels
{
    public class OrdersViewModel : ViewModelBase
    {
        public List<OrderItem> OrderItems { get; set; } = new();
        public List<OrderInProgress> OrdersInProgress { get; set; } = new();
        public Dictionary<string, decimal> TestHouseDict { get; set; } = new();
        public Dictionary<string, ProgressBar> ExpenditureBarDict { get; set; } = new();
        public DateTime SelectedDate { get; set; }
        public IOrdersRepository ordersRepo { get; set; }
        public ISchedulerRepository schedulerRepo { get; set; }
        public string GetRouteName(string route) => OrdersStatic.RouteNameDict[route];

        public readonly Dictionary<string, Type> ComponentMap = new Dictionary<string, Type>
        {
            { OrdersStatic.History.Parameter, typeof(OrdersTable) },
            { OrdersStatic.OrdersInProgress.Parameter, typeof(OrdersInProgress) },
            /*{ OrdersStatic.PendingPurchaseOrders.Parameter, typeof(OrdersPendingPurchaseOrders) }*/
        };

        public OrdersViewModel(IOrdersRepository ordersRepo,
            ISchedulerRepository schedulerRepo,
            IMapper mapper) : base(mapper)
        {
            this.ordersRepo = ordersRepo;
            this.schedulerRepo = schedulerRepo;

            SelectedDate = DateTime.Now.AddDays(-14);
        }

        public async Task PopulateOrders()
        {
            OrderItems = await ordersRepo.GetOrderItemsByDate(SelectedDate);
            OrderItems = OrderItems
                .OrderByDescending(x => x.DateSent)
                .ToList();

            if (OrderItems.Count > 0)
            {
                /*TestHouseDict = OrderItems
                    .ToDictionary(x => x.TestHouse.TestHouseName, x => OrderItems.Where(y => y.TestHouseId == x.TestHouseId).Sum(y => x.Price))
                    .OrderBy(x => x.Value)
                    .ToDictionary();*/

                TestHouseDict = OrderItems
                    .GroupBy(x => x.TestHouse.TestHouseName, x => x.Price)
                    .ToDictionary(x => x.Key, x => x.Sum())
                    .OrderByDescending(x => x.Value)
                    .ToDictionary();

                ExpenditureBarDict = TestHouseDict
                    .ToDictionary(x => x.Key, x => GetTestHouseExpenditureBar(x.Key))
                    .OrderByDescending(x => x.Value.Progress)
                    .ToDictionary();
            }

            OrdersInProgress = await ordersRepo.GetAllOrdersInProgress();

            foreach (var quote in OrdersInProgress)
            {
                quote.ScheduleItems = await schedulerRepo.GetDropZoneScheduleItemsByTENumber((int)quote.ScheduleItems.First().TENumber);
            }
        }

        private ProgressBar GetTestHouseExpenditureBar(string testHouse)
        {
            decimal topExpenditure = TestHouseDict
                .Max(x => x.Value);

            decimal testHouseExpenditure = TestHouseDict[testHouse];

            float progress = (float)((testHouseExpenditure * 100) / topExpenditure);

            return new ProgressBar(progress, MudBlazor.Color.Info);
        }

        public async Task UpdateOrderInProgress(OrderInProgress orderInProgress)
        {
            await ordersRepo.UpdateOrderInProgress(orderInProgress);
        }
    }
}
