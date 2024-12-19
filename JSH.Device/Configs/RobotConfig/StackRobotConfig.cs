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
    public class StackRobotConfig : ConfigBase
    {
        [Category("通信设置|PLC")]
        [DisplayName("PLC通信配置")]
        public SiemensConfig PLCConfig { get; set; }
        [Category("通信设置|PLC")]
        [DisplayName("PLC类型配置")]
        [BindID]
        public int PlcBindId { get; set; }
        [Category("通信设置|电芯读码器")]
        [DisplayName("电芯读码器1通信配置")]
        public TCPClientConfig BatterycodeReaderConfig { get; set; }
        [Category("通信设置|电芯读码器")]
        [DisplayName("电芯读码器1类型配置")]
        [BindID]
        public int BatterycodeReaderId { get; set; }
        [Category("通信设置|电芯读码器")]
        [DisplayName("电芯读码器2通信配置")]
        public TCPClientConfig BatterycodeTwoReaderConfig { get; set; }
        [Category("通信设置|电芯读码器")]
        [DisplayName("电芯读码器2类型配置")]
        [BindID]
        public int BatterycodeTwoReaderId { get; set; }

        [Category("通信设置|读码器")]
        [DisplayName("组盘1读码器通信配置")]
        public TCPClientConfig TraycodeReaderConfig { get; set; }
        [Category("通信设置|读码器")]
        [DisplayName("组盘2读码器通信配置")]
        public TCPClientConfig TrayTwocodeReaderConfig { get; set; }



        [Category("基础设置|测试配置")]
        [DisplayName("通道数")]
        public string ChannelCount { get; set; }
        [Category("基础设置|NG拉带")]
        [DisplayName("条码1")]
        [Browsable(false)]
        public string NGBatteryCodeOne { get; set; }
        [Category("基础设置|NG拉带")]
        [DisplayName("条码2")]
        [Browsable(false)]
        public string NGBatteryCodeTwo { get; set; }
        [Category("基础设置|NG拉带")]
        [DisplayName("条码3")]
        [Browsable(false)]
        public string NGBatteryCodeThree { get; set; }
        [Category("基础设置|NG拉带")]
        [DisplayName("条码4")]
        [Browsable(false)]
        public string NGBatteryCodeFour { get; set; }

        [Category("基础设置|托盘条码")]
        [DisplayName("组盘条码1")]
        [Browsable(false)]
        public string TrayBatteryCodeOne { get; set; }
        [Category("基础设置|托盘条码")]
        [DisplayName("组盘条码2")]
        [Browsable(false)]
        public string TrayBatteryCodeTwo { get; set; }
        [Category("基础设置|机器人夹爪")]
        [DisplayName("条码1")]
        [Browsable(false)]
        public string ClawBatteryCodeOne { get; set; } 
        [Category("基础设置|机器人夹爪")]
        [DisplayName("条码2")]
        [Browsable(false)]
        public string ClawBatteryCodeTwo { get; set; }

        [Category("基础设置|抓取位")]
        [DisplayName("条码1")]
        [Browsable(false)]
        public string GrabBatteryCodeOne { get; set; }
        [Category("基础设置|抓取位")]
        [DisplayName("条码2")]
        [Browsable(false)]
        public string GrabBatteryCodeTwo { get; set; }

        [Category("基础设置|扫码位")]
        [DisplayName("条码1")]
        [Browsable(false)]
        public string ScanBatteryCodeOne { get; set; }
        [Category("基础设置|扫码位")]
        [DisplayName("条码2")]
        [Browsable(false)]
        public string ScanBatteryCodeTwo { get; set; }



        [Category("通信设置|上层通信")]
        [DisplayName("MES接口地址")]
        [Description("地址格式:https://192.168.11.10:7788")]
        public string MESURL { get; set; }
        [Category("通信设置|上层通信")]
        [DisplayName("离线模式")] 
        public bool OfflineMode { get; set; }
    }
}
