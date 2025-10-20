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
        [Category("通信设置|COM口")]
        [DisplayName("UPS-COM")]
        public SerialConfig UPSCOMConfig { get; set; }

        [Category("通信设置|PLC")]
        [DisplayName("PLC通信配置")]
        public SiemensConfig PLCConfig { get; set; }
        [Category("通信设置|PLC")]
        [DisplayName("PLC类型配置")]
        //[BindID]
        public int PlcBindId { get; set; }
        [Category("通信设置|电芯读码器")]
        [DisplayName("电芯读码器1通信配置")]
        public TCPClientConfig BatterycodeReaderConfig { get; set; }
        [Category("通信设置|电芯读码器")]
        [DisplayName("电芯读码器1类型配置")]
        //[BindID]
        public int BatterycodeReaderId { get; set; }
        [Category("通信设置|电芯读码器")]
        [DisplayName("电芯读码器2通信配置")]
        public TCPClientConfig BatterycodeTwoReaderConfig { get; set; }
        [Category("通信设置|电芯读码器")]
        [DisplayName("电芯读码器2类型配置")]
        //[BindID]
        public int BatterycodeTwoReaderId { get; set; }

        [Category("通信设置|读码器")]
        [DisplayName("组盘1读码器通信配置")]
        public ModelbusConfig TraycodeReaderConfig { get; set; }
        [Category("通信设置|读码器")]
        [DisplayName("组盘2读码器通信配置")]
        public ModelbusConfig TrayTwocodeReaderConfig { get; set; }



        [Category("基础设置|测试配置")]
        [DisplayName("托盘电池总数")]
        public int ChannelCount { get; set; }
        [Category("基础设置|测试配置")]
        [DisplayName("设备工序")]
        public string Operation { get; set; }

        #region
        [Category("基础设置|NG拉带")]
        [Browsable(false)]
        public string[] NGBatteryCode = new string[2];
        [Browsable(false)]
        public int[] NGBatteryCodeStatus = new int[2];

        [Category("基础设置|机器人夹爪")]
        [Browsable(false)]
        public string[] ClawBatteryCode = new string[2];
        [Browsable(false)]
        public int[] ClawBatteryCodeStatus = new int[2];

        [Category("基础设置|抓取位")]
        [Browsable(false)]
        public string[] GrabBatteryCode = new string[2];
        [Browsable(false)]
        public int[] GrabBatteryCodeStatus = new int[2];

        [Category("基础设置|扫码位")]
        [Browsable(false)]
        public string[] ScanBatteryCode = new string[2];
        [Browsable(false)]
        public int[] ScanBatteryCodeStatus = new int[2];
        private string trayBatteryCodeOne;
        private string trayBatteryCodeTwo;

        [Category("基础设置|托盘条码")]
        [DisplayName("组盘条码1")]
        [Browsable(false)]
        public string TrayBatteryCodeOne { get => trayBatteryCodeOne?.Replace("\n", "").Replace("\t", "").Replace("\r", "").Replace("\0", "").Trim(); set => trayBatteryCodeOne = value; }

        [Category("基础设置|托盘条码")]
        [DisplayName("组盘条码2")]
        [Browsable(false)]
        public string TrayBatteryCodeTwo { get => trayBatteryCodeTwo?.Replace("\n", "").Replace("\t", "").Replace("\r", "").Replace("\0", "").Trim(); set => trayBatteryCodeTwo = value; }
        #endregion


        [Category("通信设置|上层通信")]
        [DisplayName("MES接口地址")]
        [Description("地址格式:https://192.168.11.10:7788")]
        public string MESURL { get; set; }
        [Category("通信设置|上层通信")]
        [DisplayName("离线模式")]
        public bool OfflineMode { get; set; }
    }
}
