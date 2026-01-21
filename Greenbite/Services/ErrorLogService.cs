using Bridge.Models;
using Bridge.Repositories.Contracts;
using System;

namespace Bridge.Services
{
    public class ErrorLogService(IActionLogRepository logRepo)
    {
        private bool isErrorLogged = false;
        private int charLimit = 500;

        public async Task<ActionLog> CreateErrorLog(Exception exception, int userId)
        {
            var objName = exception.GetType().Name;
            var oldJson = exception.Message;
            var newJson = exception.StackTrace ?? "Missing Stack Trace";

            var newLog = new ActionLog()
            {
                DateTime = DateTime.Now,
                InnerObjectId = -1,
                ObjectName = objName,
                OldObjectJson = oldJson.Substring(0, Math.Min(oldJson.Length, charLimit)),
                NewObjectJson = newJson.Substring(0, Math.Min(newJson.Length, charLimit)),
                IsUndo = false,
                UserId = userId
            };

            if (!isErrorLogged)
            {
                isErrorLogged = true;

                await logRepo.CreateActionLog(newLog);
            }

            newLog.OldObjectJson = oldJson;
            newLog.NewObjectJson = newJson;

            return newLog;
        }
    }
}
