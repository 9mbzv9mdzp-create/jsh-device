using System;

namespace Communication.Interface
{
    /// <summary>
    /// 所有需要日志记录的，都继承这个接口
    /// </summary>
    public interface ILog
    {
        /// <summary>
        /// 进行日志
        /// </summary>
        event Action<object, LogEventArgs> Log;
    }

    public sealed class LogEventArgs : EventArgs
    {
        public InfoLevel Level { get; set; }
        public string Message { get; set; }
        public string LogName { get; set; }
        public int ErrorCode { get; set; }
        public bool IsSuccess { get; set; }
        public DateTime LogTime { get; set; }
        public override string ToString()
        {
            return $"[{LogName}].[{Level}].[{ErrorCode}].[{Message}]";
        }
    }

    public enum InfoLevel
    {
        /// <para>levle:1.调试信息</para> 
        /// <para>levle:2.普通信息</para> 
        /// <para>levle:3.警告信息</para> 
        /// <para>levle:4.错误信息</para> 
        /// <para>levle:5.异常信息</para> 
        /// <para>levle:6.报警信息</para> 
        Debug = 1,
        Information = 2,
        Warning = 3,
        Error = 4,
        Exception = 5,
        Alarm = 6,
    }
}
