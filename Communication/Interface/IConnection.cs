namespace Communication.Interface
{
    /// <summary>
    /// 连接
    /// </summary>
    public interface IConnection  
    {
         
        string DeviceName { get;   }

        bool IsConnected { get; }
        /// <summary>
        /// 连接
        /// </summary>
        /// <returns></returns>
        Result Connect();
        /// <summary>
        /// 断开连接
        /// </summary>
        /// <returns></returns>
        Result Disconnect();

    }
}
