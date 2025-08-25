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
    public class SortRobotConfig : ConfigBase
    {
        [Category("通信设置|COM口")]
        [DisplayName("UPS-COM")]
        public SerialConfig UPSCOMConfig { get; set; }
        [Category("通信设置|PLC")]
        [DisplayName("PLC通信配置")]
        public SiemensConfig PLCConfig { get; set; }
        [Category("通信设置|PLC")]
        [DisplayName("PLC类型配置")]
        [BindID]
        public int PlcBindId { get; set; }
        [Category("通信设置|读码器")]
        [DisplayName("分选位读码器通信配置")]
        public ModelbusConfig TraycodeReaderConfig { get; set; }
        [Category("通信设置|读码器")]
        [DisplayName("复测位读码器通信配置")]
        public ModelbusConfig TrayTwocodeReaderConfig { get; set; }


        [Category("基础设置|测试配置")]
        [DisplayName("托盘电池总数")]
        public int ChannelCount { get; set; }
        [Category("基础设置|测试配置")]
        [DisplayName("设备工序")]
        public string Operation { get; set; }
        [Category("基础设置|测试配置")]
        [DisplayName("复测工序")]
        public string ResetOperation { get; set; }
        [Category("基础设置|测试配置")]
        [DisplayName("复测组盘超时时间")]
        public int ResetTime { get; set; }
        [Category("基础设置|测试配置")]
        [DisplayName("复测组盘开始时间")]
        [Browsable(false)]
        public DateTime ResetStartTime { get; set; }


        [Category("基础设置|托盘条码")]
        [DisplayName("分选位托盘条码")]
        [Browsable(false)]
        public string TrayBatteryCodeOne { get; set; }
        [Category("基础设置|托盘条码")]
        [DisplayName("复测位托盘条码")]
        [Browsable(false)]
        public string TrayBatteryCodeTwo { get; set; }

        [Category("基础设置|机器人夹爪")]
        [Browsable(false)]
        public string[] ClawBatteryCode = new string[2];
        [Browsable(false)]
        public int[] ClawBatteryCodeStatus = new int[2];


        [Category("通信设置|上层通信")]
        [DisplayName("MES接口地址")]
        [Description("地址格式:https://192.168.11.10:7788")]
        public string MESURL { get; set; }
        [Category("通信设置|上层通信")]
        [DisplayName("离线模式")]
        public bool OfflineMode { get; set; }
    }
}
