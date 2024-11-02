using Communication.Configs;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Net.NetworkInformation;
using System.Text;
using System.Threading.Tasks;

namespace Communication.TCP
{
    /// <summary>
    /// 基于TCP/IP通信协议的基类
    /// </summary>
    public abstract class TCPBase: Base.CommunicationBase
    {
        public TCPBase() { }
        public TCPBase(ConfigBase config) : base(config) { }
        private new TCPConfig Config => base.Config as TCPConfig;
        public override bool IsConnected => TryPing();
        private int PingTimeout => 5000;
        private object _pingLock = new object();
        /// <summary>
        /// 对ip进行一次ping检查，判断网络是否超时
        /// </summary>
        /// <param name="result"></param>
        /// <returns></returns>
        protected bool CheckPingTimeout(out Result result)
        {
            var ping = TryPing();
            result = new Result()
            {
                ErrorCode = ErrorCode.PING_FAIL,
                IsSuccess = ping,
                Message = $"{DeviceName}.{Config.IP}:{Config.Port},连接超过[{PingTimeout}]毫秒，检查网络连接！"
            };
            return ping;
        }

        protected override bool TryPing()
        {
            lock (_pingLock)
            {
                if (!(Config is TCPConfig tcp)) return false;
                var pingReuslt = ping.Send(tcp.IP, PingTimeout);//Ping.Send() 方法是同步的，如果不加同步锁会导致抛错
                return pingReuslt.Status == IPStatus.Success;
            } 
        }
        public override string ToString()
        {
            return $"{DeviceName}[{Config.IP}:{Config.Port}]";
        }
    }
   
}
