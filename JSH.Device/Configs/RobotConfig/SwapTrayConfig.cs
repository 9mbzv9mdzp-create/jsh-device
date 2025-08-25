using Communication.Configs;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.ComponentModel;
using System.Threading.Tasks;
using JSH.Device.Tools.PropertyGird;

namespace JSH.Device.Configs.RobotConfig
{
    public class SwapTrayConfig : ConfigBase
    {
        public SwapTrayType SwapType { get; set; } = SwapTrayType.注塑换拘束;

        [Category("通信设置|PLC")]
        [DisplayName("PLC通信配置")]
        public SiemensConfig PLCConfig { get; set; }

        [Category("通信设置|PLC")]
        [DisplayName("PLC类型配置")]
        //[BindID]
        public int PlcBindId { get; set; }

        public TCPClientConfig TraycodeRead1 { get; set; }
        public TCPClientConfig TraycodeRead2 { get; set; }



    }
    public enum SwapTrayType
    {
        注塑换拘束 = 1,
        拘束换注塑 = 2,
    }
}
