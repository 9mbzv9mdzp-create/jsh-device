using Communication;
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
    public class BreakRobotConfig : ConfigBase
    {
        [LCategory("通信设置|PLC")]
        [LDisplayName("PLC通信配置")]
        //[BindID]
        public SiemensConfig PLCConfig { get; set; }
        [Category("通信设置|PLC")]
        [DisplayName("PLC类型配置")]
        //[BindID]
        public int PlcBindId { get; set; }

        [Category("通信设置|托盘读码器")]
        [DisplayName("拆盘1读码器通信配置")]
        public ModelbusConfig TraycodeReaderConfig { get; set; }
        [Category("通信设置|托盘读码器")]
        [DisplayName("拆盘2读码器通信配置")]
        public ModelbusConfig TraycodeTwoReaderConfig { get; set; }
        [Category("通信设置|托盘读码器")]
        [DisplayName("复测盘读码器通信配置")]
        public ModelbusConfig TraycodeRetestReaderConfig { get; set; }

        [Category("通信设置|UPS")]
        [DisplayName("UPS通讯配置")]
        public SerialConfig UPSConfig { get; set; }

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


        #region

        [Category("基础设置|E99拉带")]
        [Browsable(false)]
        public string[] E99BatteryCode = new string[1];
        [Browsable(false)]
        public int[] E99BatteryCodeStatus = new int[1];


        [Category("基础设置|NG拉带")]
        [Browsable(false)]
        public string[] NGBatteryCode = new string[1];
        [Browsable(false)]
        public int[] NGBatteryCodeStatus = new int[1];


        [Category("基础设置|OK缓存位")]
        [Browsable(false)]
        public string[] OKCacheBatteryCode = new string[2];
        [Browsable(false)]
        public int[] OKCacheBatteryCodeStatus = new int[2];


        [Category("基础设置|复测缓存位")]
        [Browsable(false)]
        public string[] ReCacheBatteryCode = new string[2];
        [Browsable(false)]
        public int[] ReCacheBatteryCodeStatus = new int[2];




        [Category("基础设置|OK拉带1")]
        [Browsable(false)]
        public string[] OKBelt1BatteryCode = new string[2];
        [Browsable(false)]
        public int[] OKBelt1BatteryCodeStatus = new int[2];


        [Category("基础设置|OK拉带2")]
        [Browsable(false)]
        public string[] OKBelt2BatteryCode = new string[2];




        [Category("基础设置|机器人夹爪")]
        [Browsable(false)]
        public string[] ClawBatteryCode = new string[2];
        [Browsable(false)]
        public int[] ClawBatteryCodeStatus = new int[2];


        #endregion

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
