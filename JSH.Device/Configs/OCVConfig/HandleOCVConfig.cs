using Communication.Configs;
using Communication.DataAnnotations;
using System;
using System.Collections.Generic;
using System.ComponentModel;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace JSH.Device.Configs.OCVConfig
{
    public class HandleOCVConfig : OCVConfigBase
    {
        [Category("通信设置|LAN口表")]
        [DisplayName("电压表通讯")]
        public TCPClientConfig VoltaMeterConfig { get; set; }

        [Category("通信设置|LAN口表")]
        [DisplayName("内阻表通讯")]
        public TCPClientConfig ResistanceMeterConfig { get; set; }
    }
}
