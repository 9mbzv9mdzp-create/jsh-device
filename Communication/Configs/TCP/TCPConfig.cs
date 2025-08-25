using Communication.DataAnnotations;
using System;
using System.Collections.Generic;
using System.ComponentModel;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace Communication.Configs
{
    public class TCPConfig : ConfigBase
    {
        [LDisplayName("IP地址")]
        public string IP { get; set; }
        [LDisplayName("端口号")]
        public int Port { get; set; }
        [LDisplayName("连接超时时间")]
        public int ConnectTimeOut { get; set; } = 1000;
        [LDisplayName("接收超时时间")]
        public int ReceiveTimeOut { get; set; } = 1000;
        public override string ToString()
        {
            return $"{DeviceName}.{IP}.{Port}";
        }
    }
}
