using Communication.DataAnnotations;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace Communication.Configs
{
    public class TCPConfig : ConfigBase
    {
        
        public string IP { get; set; } 
        public int Port { get; set; } 
        public int ConnectTimeOut { get; set; } = 1000;
   
        public int ReceiveTimeOut { get; set; } = 1000;
        public override string ToString()
        {
            return $"{DeviceName}.{IP}.{Port}";
        }
    }
}
