using Communication.Interface;
using System;
using System.Collections.Generic;
using Utility;
using static Communication.ErrorCode;

namespace Communication.MsgBase
{
    /// <summary>
    /// 简单基础的消息基类
    /// </summary>
    public abstract class SimpleMsgBase : ILog
    {
        public event Action<object, LogEventArgs> Log;
        protected int maxCount = 3;
        protected virtual Result ShowMsg(string msg, string otherName = null,int alarmcode = 0)
        {
            if (alarmcode > 0)
            {
                return ShowAlarm(msg, otherName, alarmcode);
            }
            return ShowInfo(msg, otherName);
        }
        protected virtual Result ShowAlarm(string msg, int alarmCode = 0)
        {
            return LogInfo(msg, InfoLevel.Alarm, alarmCode == 0 ? ALARM : alarmCode, isSuccess: false);
        }
        protected virtual Result ShowAlarm(string msg, string otherLogName, int alarmCode = 0)
        {
            return LogInfo(msg, InfoLevel.Alarm, alarmCode == 0 ? ALARM : alarmCode, isSuccess: false, logName: otherLogName);
        }
        protected virtual  Result ShowInfo(string msg,string otherName = null)
        {
          return  LogInfo(msg, InfoLevel.Information, SUCCESS, isSuccess: true,logName : otherName);
        }
        protected virtual  Result ShowError(string msg, int errorCode)
        {
            return LogInfo(msg, InfoLevel.Error, errorCode, isSuccess: false);
        }
        protected virtual  Result ShowWarning(string msg)
        {
            return LogInfo(msg, InfoLevel.Warning, 0, isSuccess: false);
        }
        protected virtual  Result ShowDebug(string msg)
        {
            return LogInfo(msg, InfoLevel.Debug, 0, isSuccess: true);
        }
        protected virtual  Result ShowException(string msg, Exception ex)
        {
            return LogInfo($"{msg}.{ex.GetExceptionString()}", InfoLevel.Exception, SYSTEM_ERROR , isSuccess: false);
        }
      
        protected virtual Result LogInfo(string msg, InfoLevel level = InfoLevel.Information, int errorCode = 0, string logName = "", bool isSuccess = false)
        { 
            var e = new LogEventArgs()
            {
                LogName = string.IsNullOrWhiteSpace(logName) ? this.ToString() ?? "empty" : logName,
                Level = level,
                Message = msg,
                ErrorCode = errorCode,
                LogTime = DateTime.Now,
                IsSuccess= true,
            };
            LogEvent(this, e);
            return new Result()
            {
                IsSuccess = isSuccess,
                ErrorCode = e.ErrorCode,
                Message = $"{DateTime.Now:yyyy-MM-dd HH:mm:ss:ffff}:[{e.LogName}].[{e.Level}].[{e.ErrorCode}].{e.Message}"
            };
        }
      
        /// <summary>
        /// 总日志输出
        /// </summary>
        /// <param name="sender"></param>
        /// <param name="e"></param>
        protected void LogEvent(object sender, LogEventArgs e)
        {
            if (cahceMsg.Count > maxCount)
            {
                cahceMsg.RemoveAt(0);
            }
         
            if (cahceMsg.Contains(e.Message))
            {
                return;
            }
            else
            {
                cahceMsg.Add(e.Message); 
            } 
            Log?.Invoke(sender, e);
        }
        /// <summary>
        /// 检查消息缓存是否存在该信息
        /// </summary>
        /// <param name="msg"></param>
        /// <returns></returns>
        protected bool CheckMsgCache(string msg)
        {
            return cahceMsg.Contains(msg);
        }
       readonly List<string> cahceMsg = new List<string>(); 
    }
}
