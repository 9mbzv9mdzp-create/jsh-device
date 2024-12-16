using Communication.Configs;
using System;
using System.Collections.Generic;
using System.ComponentModel;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace JSH.Device.Configs.RobotConfig
{
    public class BreakRobotConfig:ConfigBase
    {
        [Category("通信设置|PLC")]
        [DisplayName("PLC通信配置")]
        public TCPConfig PLCConfig { get; set; }

        [Category("通信设置|读码器")]
        [DisplayName("电芯读码器1通信配置")]
        public TCPClientConfig BatterycodeReaderConfig { get; set; } 
        [Category("通信设置|读码器")]
        [DisplayName("拆盘1读码器通信配置")]
        public TCPClientConfig TraycodeReaderConfig { get; set; }
        [Category("通信设置|读码器")]
        [DisplayName("拆盘2读码器通信配置")]
        public TCPClientConfig TraycodeTwoReaderConfig { get; set; }
        [Category("通信设置|读码器")]
        [DisplayName("复测盘读码器通信配置")]
        public TCPClientConfig TraycodeRetestReaderConfig { get; set; }


        [Category("通信设置|上层通信")]
        [DisplayName("WCS接口地址")]
        [Description("地址格式:https://192.168.11.10:7788")]

        public string WCSURL { get; set; }
        [Category("通信设置|上层通信")]
        [DisplayName("MES接口地址")]
        [Description("地址格式:https://192.168.11.10:7788")]
        public string MESURL { get; set; }
    }
}
