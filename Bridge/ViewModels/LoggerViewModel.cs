using Bridge.Models.Scheduler;
using Bridge.Models;
using Bridge.Repositories.Contracts;
using Bridge.Components.Configurations;
using Bridge.Models.Static;
using Bridge.Components.Logger;
using Bridge.Models.Logger;
using AutoMapper;

namespace Bridge.ViewModels
{
    public class LoggerViewModel : ViewModelBase
    {
        public List<LoggerItem> LoggerItems { get; set; } = new();
        public List<LoggerDiaryItem> LoggerDiaryItems { get; set; } = new();
        public ILoggerRepository loggerRepo { get; set; }
        public string GetModeName(string route) => LoggerStatic.RouteNameDict[route];
        public int? SelectedLoggerItemId { get; set; }

        public readonly Dictionary<string, Type> ComponentMap = new Dictionary<string, Type>
        {
            { LoggerStatic.Table.Parameter, typeof(LoggerTable) },
            { LoggerStatic.Diary.Parameter, typeof(LoggerDiary) }
        };

        public LoggerViewModel(ILoggerRepository loggerRepo,
            IMapper mapper) : base(mapper)
        {
            this.loggerRepo = loggerRepo;
        }

        public async Task PopulateLoggerItems()
        {
            LoggerItems = await loggerRepo.GetLoggerItems();

            LoggerItems = LoggerItems
                .Where(x => x.ScheduleItem.CompletionDate != null)
                .ToList();

            LoggerDiaryItems = await GetLoggerDiaryItems();

            /*LoggerDiaryItem hi = new()
            {
                ReportNumber = "ReportNo2",
                ReportNumberFull = "RepFull2",
                Temperature = 23.4m,
                Humidity = 55.5m,
                Voltage = 12.3m,
                WarmUpTime = 4.3m,
                LineItems = new() { new LoggerDiaryLineItem() { Date = DateTime.Now, LineContent = "now", LoggerDiaryItemId = 1 }, new LoggerDiaryLineItem() { Date = DateTime.MinValue, LineContent = "min", LoggerDiaryItemId = 2 } },
                CorrectionFileLines = new() { new LoggerCorrectionFileLine() { CorrectionFile = "Corr", FileName = "Name", LoggerDiaryItemId = 1 }, new LoggerCorrectionFileLine() { CorrectionFile = "help", FileName = "me", LoggerDiaryItemId = 2 } },
                LoggerItemId = 2,
                UserId = 1,
            };

            await loggerRepo.CreateLoggerDiaryItem(hi);*/
        }

        public async Task<List<LoggerDiaryItem>> GetLoggerDiaryItems()
        {
            var items = await loggerRepo.GetLoggerDiaryItems();
            List<LoggerDiaryItem> result = new();

            var grouped = items.GroupBy(x => x.LoggerDiaryItemId);

            foreach (var group in grouped)
            {
                var distinctGroup = group
                    .DistinctBy(x => x.LineItemHelper?.LoggerDiaryLineItemId);

                var firstOfGroup = distinctGroup.First();

                firstOfGroup.LineItems = new();
                if (firstOfGroup.LineItemHelper != null)
                    firstOfGroup.LineItems.Add(firstOfGroup.LineItemHelper);

                foreach (var restOfGroup in distinctGroup.Skip(1))
                {
                    if (restOfGroup.LineItemHelper != null)
                        firstOfGroup.LineItems.Add(restOfGroup.LineItemHelper);
                }

                distinctGroup = group
                    .DistinctBy(x => x.CorrectionFileLineHelper?.LoggerCorrectionFileLineId);

                firstOfGroup.CorrectionFileLines = new();
                if (firstOfGroup.CorrectionFileLineHelper != null)
                    firstOfGroup.CorrectionFileLines.Add(firstOfGroup.CorrectionFileLineHelper);

                foreach (var restOfGroup in distinctGroup.Skip(1))
                {
                    if (restOfGroup.CorrectionFileLineHelper != null)
                        firstOfGroup.CorrectionFileLines.Add(restOfGroup.CorrectionFileLineHelper);
                }

                result.Add(firstOfGroup);
            }
            
            return result;
        }

        public async Task AddLoggerDiaryItem(LoggerDiaryItem loggerDiaryItem)
        {
            await loggerRepo.CreateLoggerDiaryItem(loggerDiaryItem);
        }

        public async Task DeleteLoggerDiaryItem(int loggerDiaryItemId)
        {
            await loggerRepo.DeleteLoggerItem(loggerDiaryItemId);
        }
    }
}
