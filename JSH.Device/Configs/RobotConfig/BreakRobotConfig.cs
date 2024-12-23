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
    public class BreakRobotConfig:ConfigBase
    {
        [Category("通信设置|PLC")]
        [DisplayName("PLC通信配置")]
        [BindID]
        public SiemensConfig PLCConfig { get; set; }
        [Category("通信设置|PLC")]
        [DisplayName("PLC类型配置")]
        [BindID]
        public int PlcBindId { get; set; }

        [Category("通信设置|托盘读码器")]
        [DisplayName("拆盘1读码器通信配置")]
        public TCPClientConfig TraycodeReaderConfig { get; set; }
        [Category("通信设置|托盘读码器")]
        [DisplayName("拆盘2读码器通信配置")]
        public TCPClientConfig TraycodeTwoReaderConfig { get; set; }
        [Category("通信设置|托盘读码器")]
        [DisplayName("复测盘读码器通信配置")]
        public TCPClientConfig TraycodeRetestReaderConfig { get; set; }


        [Category("基础设置|测试配置")]
        [DisplayName("通道数")]
        public int ChannelCount { get; set; }

        [Category("基础设置|机器人配对位")]
        [DisplayName("条码1")]
        [Browsable(false)]
        public string PairBatteryCodeOne { get; set; }
        [Category("基础设置|机器人配对位")]
        [DisplayName("条码2")]
        [Browsable(false)]
        public string PairBatteryCodeTwo { get; set; }
        [Category("基础设置|机器人配对位")]
        [DisplayName("条码3")]
        [Browsable(false)]
        public string PairBatteryCodeThree { get; set; }
        [Category("基础设置|机器人配对位")]
        [DisplayName("条码4")]
        [Browsable(false)]
        public string PairBatteryCodeFour { get; set; }

        [Category("基础设置|二注拉带")]
        [DisplayName("条码1")]
        [Browsable(false)]
        public string ShdBatteryCodeOne { get; set; }
        [Category("基础设置|二注拉带")]
        [DisplayName("条码2")]
        [Browsable(false)]
        public string ShdBatteryCodeTwo { get; set; }
        [Category("基础设置|二注拉带")]
        [DisplayName("条码3")]
        [Browsable(false)]
        public string ShdBatteryCodeThree { get; set; }
        [Category("基础设置|二注拉带")]
        [DisplayName("条码4")]
        [Browsable(false)]
        public string ShdBatteryCodeFour { get; set; }

        [Category("基础设置|机器人夹爪")]
        [DisplayName("条码1")]
        [Browsable(false)]
        public string ClawBatteryCodeOne { get; set; }
        [Category("基础设置|机器人夹爪")]
        [DisplayName("条码2")]
        [Browsable(false)]
        public string ClawBatteryCodeTwo { get; set; }

        [Category("基础设置|托盘条码")]
        [DisplayName("条码1")]
        [Browsable(false)]
        public string TrayBatteryCodeOne { get; set; }

        [Category("基础设置|托盘条码")]
        [DisplayName("条码2")]
        [Browsable(false)]
        public string TrayBatteryCodeTwo { get; set; }
        [Category("基础设置|托盘条码")]
        [DisplayName("复测条码")]
        [Browsable(false)]
        public string TrayBatteryCodeRetest { get; set; }

        [Category("通信设置|上层通信")]
        [DisplayName("MES接口地址")]
        [Description("地址格式:https://192.168.11.10:7788")]
        public string MESURL { get; set; }
        [Category("通信设置|上层通信")]
        [DisplayName("离线模式")]
        public bool OfflineMode { get; set; }
    }
}
