using Communication.Configs;
using JSH.Device.Tools.PropertyGird;
using System;
using System.Collections.Generic;
using System.ComponentModel;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace JSH.Device.Configs.RobotConfig
{
    public class GradeRobotConfig:ConfigBase
    {
        [Category("通信设置|PLC")]
        [DisplayName("PLC通信配置")]
        public SiemensConfig PLCConfig { get; set; }
        [Category("通信设置|PLC")]
        [DisplayName("PLC类型配置")]
        [BindID]
        public int PlcBindId { get; set; }

    }
}
