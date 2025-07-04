using Bridge.Models;
using Bridge.Repositories.Contracts;
using System;

namespace Bridge.Services
{
    public class ErrorLogService(IActionLogRepository logRepo)
    {
        private bool isErrorLogged = false;
        private int charLimit = 250;

        public async Task CreateErrorLog(Exception exception, int userId)
        {
            if (!isErrorLogged)
            {
                isErrorLogged = true;

                var newLog = new ActionLog()
                {
                    DateTime = DateTime.Now,
                    InnerObjectId = -1,
                    ObjectName = exception.GetType().Name,
                    OldObjectJson = exception.Message.Substring(0, charLimit),
                    NewObjectJson = exception.StackTrace?.Substring(0, charLimit) ?? "Missing Stack Trace",
                    IsUndo = false,
                    UserId = userId
                };

                await logRepo.CreateActionLog(newLog);
            }
        }
    }
}
