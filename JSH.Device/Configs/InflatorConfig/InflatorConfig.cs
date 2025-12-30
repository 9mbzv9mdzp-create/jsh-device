using Communication.Configs;
using Communication.DataAnnotations;
using DataBase.Entity;
using JSH.Device.Tools.PropertyGird;
using System;
using System.Collections.Generic;
using System.ComponentModel;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace JSH.Device.Configs.InflatorConfig
{
     public class InflatorConfig : ConfigBase
    {
        #region 通信设置
        [Category("通信设置|PLC")]
        [DisplayName("PLC通信配置")]
        public SiemensConfig PLCConfig { get; set; }
        [Category("通信设置|PLC")]
        [DisplayName("PLC类型配置")]
        public int PlcBindId { get; set; }

        [Category("通信设置|托盘读码器")]
        [DisplayName("一层读码器通信配置")]
        public TCPClientConfig TraycodeReaderConfig { get; set; }
        [Category("通信设置|托盘读码器")]
        [DisplayName("二层读码器通信配置")]
        public TCPClientConfig TraycodeTwoReaderConfig { get; set; }

        [Category("通信设置|UPS")]
        [DisplayName("UPS通讯配置")]
        public SerialConfig UPSConfig { get; set; }

        [Category("通信设置|上层通信")]
        [DisplayName("MES接口地址")]
        [Description("地址格式:https://192.168.11.10:7788")]
        public string MESURL { get; set; }
        [Category("通信设置|上层通信")]
        [DisplayName("离线模式")]
        public bool OfflineMode { get; set; }
        #endregion

        #region 基础设置
        [Category("基础设置|测试配置")]
        [DisplayName("托盘电池总数")]
        [Browsable(false)]
        public int ChannelCount { get; set; }
        [Category("基础设置|托盘条码")]
        [DisplayName("一层条码")]
        public string TrayBatteryCodeOne { get; set; }

        [Category("基础设置|托盘条码")]
        [DisplayName("二层条码")]
        public string TrayBatteryCodeTwo { get; set; }
        #endregion

        #region 一层参数设置
        [Category("一层参数设置|阶段一")]
        [DisplayName("阶段一充气压力")]
        public int FirstPress { get; set; } = 100;

        [Category("一层参数设置|阶段一")]
        [DisplayName("阶段一充气上限")]
        public int FirstPressMax { get; set; } = 0;

        [Category("一层参数设置|阶段一")]
        [DisplayName("阶段一充气下限")]
        public int FirstPressMin { get; set; } = 0;

        [Category("一层参数设置|阶段一")]
        [DisplayName("阶段一充气时间")]
        public int FirstPressTime { get; set; } = 300;    

        [Category("一层参数设置|阶段二")]
        [DisplayName("阶段二充气压力")]
        public int SecondPress { get; set; } = 0;

        [Category("一层参数设置|阶段二")]
        [DisplayName("阶段二充气上限")]
        public int SecondPressMax { get; set; } = 0;

        [Category("一层参数设置|阶段二")]
        [DisplayName("阶段二充气下限")]
        public int SecondPressMin { get; set;} = 0;

        [Category("一层参数设置|阶段二")]
        [DisplayName("阶段二充气时间")]
        public int SecondPressTime { get; set; } = 300;

        [Category("一层参数设置|阶段三")]
        [DisplayName("阶段三充气压力")]
        public int ThirdPress { get; set;} = 0;

        [Category("一层参数设置|阶段三")]
        [DisplayName("阶段三充气上限")]
        public int ThirdPressMax { get;set; } = 0;

        [Category("一层参数设置|阶段三")]
        [DisplayName("阶段三充气下限")]
        public int ThirdPressMin { get;set; } = 0;

        [Category("一层参数设置|阶段三")]
        [DisplayName("阶段三充气时间")]
        public int ThirdPressTime { get; set; } = 300;

        [Category("一层参数设置|阶段一")]
        [DisplayName("阶段一泄压压力")]
        public int FirstPump { get; set; } = 0;

        [Category("一层参数设置|阶段一")]
        [DisplayName("阶段一泄压上限")]
        public int FirstPumpMax { get; set; } = 0;

        [Category("一层参数设置|阶段一")]
        [DisplayName("阶段一泄压下限")]
        public int FirstPumpMin { get; set; } = 0;

        [Category("一层参数设置|阶段一")]
        [DisplayName("阶段一泄压时间")]
        public int FirstPumpTime { get; set; } = 0;

        [Category("一层参数设置|阶段二")]
        [DisplayName("阶段二泄压压力")]
        public int SecondPump { get; set; } = 0;

        [Category("一层参数设置|阶段二")]
        [DisplayName("阶段二泄压上限")]
        public int SecondPumpMax { get; set; } = 0;

        [Category("一层参数设置|阶段二")]
        [DisplayName("阶段二泄压下限")]
        public int SecondPumpMin { get; set; } = 0;

        [Category("一层参数设置|阶段二")]
        [DisplayName("阶段二泄压时间")]
        public int SecondPumpTime { get; set; } = 0;

        [Category("一层参数设置|阶段三")]
        [DisplayName("阶段三泄压压力")]
        public int ThirdPump { get; set; } = 0;

        [Category("一层参数设置|阶段三")]
        [DisplayName("阶段三泄压上限")]
        public int ThirdPumpMax { get; set; } = 0;

        [Category("一层参数设置|阶段三")]
        [DisplayName("阶段三泄压下限")]
        public int ThirdPumpMin { get; set; } = 0;

        [Category("一层参数设置|阶段三")]
        [DisplayName("阶段三泄压时间")]
        public int ThirdPumpTime { get; set; } = 0;

        #endregion

        #region 二层参数设置
        [Category("二层参数设置|阶段一")]
        [DisplayName("阶段一充气压力")]
        public int FirstPress2 { get; set; } = 100;

        [Category("二层参数设置|阶段一")]
        [DisplayName("阶段一充气上限")]
        public int FirstPressMax2 { get; set; } = 0;

        [Category("二层参数设置|阶段一")]
        [DisplayName("阶段一充气下限")]
        public int FirstPressMin2 { get; set; } = 0;

        [Category("二层参数设置|阶段一")]
        [DisplayName("阶段一充气时间")]
        public int FirstPressTime2 { get; set; } = 300;

        [Category("二层参数设置|阶段二")]
        [DisplayName("阶段二充气压力")]
        public int SecondPress2 { get; set; } = 0;

        [Category("二层参数设置|阶段二")]
        [DisplayName("阶段二充气上限")]
        public int SecondPressMax2 { get; set; } = 0;

        [Category("二层参数设置|阶段二")]
        [DisplayName("阶段二充气下限")]
        public int SecondPressMin2 { get; set; } = 0;

        [Category("二层参数设置|阶段二")]
        [DisplayName("阶段二充气时间")]
        public int SecondPressTime2 { get; set; } = 300;

        [Category("二层参数设置|阶段三")]
        [DisplayName("阶段三充气压力")]
        public int ThirdPress2 { get; set; } = 0;

        [Category("二层参数设置|阶段三")]
        [DisplayName("阶段三充气上限")]
        public int ThirdPressMax2 { get; set; } = 0;

        [Category("二层参数设置|阶段三")]
        [DisplayName("阶段三充气下限")]
        public int ThirdPressMin2 { get; set; } = 0;

        [Category("二层参数设置|阶段三")]
        [DisplayName("阶段三充气时间")]
        public int ThirdPressTime2 { get; set; } = 300;

        [Category("二层参数设置|阶段一")]
        [DisplayName("阶段一泄压压力")]
        public int FirstPump2 { get; set; } = 0;

        [Category("二层参数设置|阶段一")]
        [DisplayName("阶段一泄压上限")]
        public int FirstPumpMax2 { get; set; } = 0;

        [Category("二层参数设置|阶段一")]
        [DisplayName("阶段一泄压下限")]
        public int FirstPumpMin2 { get; set; } = 0;

        [Category("二层参数设置|阶段一")]
        [DisplayName("阶段一泄压时间")]
        public int FirstPumpTime2 { get; set; } = 0;

        [Category("二层参数设置|阶段二")]
        [DisplayName("阶段二泄压压力")]
        public int SecondPump2 { get; set; } = 0;

        [Category("二层参数设置|阶段二")]
        [DisplayName("阶段二泄压上限")]
        public int SecondPumpMax2 { get; set; } = 0;

        [Category("二层参数设置|阶段二")]
        [DisplayName("阶段二泄压下限")]
        public int SecondPumpMin2 { get; set; } = 0;

        [Category("二层参数设置|阶段二")]
        [DisplayName("阶段二泄压时间")]
        public int SecondPumpTime2 { get; set; } = 0;

        [Category("二层参数设置|阶段三")]
        [DisplayName("阶段三泄压压力")]
        public int ThirdPump2 { get; set; } = 0;

        [Category("二层参数设置|阶段三")]
        [DisplayName("阶段三泄压上限")]
        public int ThirdPumpMax2 { get; set; } = 0;

        [Category("二层参数设置|阶段三")]
        [DisplayName("阶段三泄压下限")]
        public int ThirdPumpMin2 { get; set; } = 0;

        [Category("二层参数设置|阶段三")]
        [DisplayName("阶段三泄压时间")]
        public int ThirdPumpTime2 { get; set; } = 0;

        #endregion

        #region NG设置
        [Category("NG参数设置|NG参数")]
        [DisplayName("连续NG报警次数")]
        public int RepeatNGCount { get; set; } = 3;

        [Category("NG参数设置|NG参数")]
        [DisplayName("当日NG报警次数")]
        public int DayNGCount { get; set; } = 3;
        #endregion

        [DisplayName("泄露率计算公式")]
        [CalculateConfig(typeof(wcs_inflator_test))]
        public string LeakageRate { get; set; }
        [Category("工艺设置|工艺配置")]
        public List<InflatorProcessConfig> InflatorProcessConfigs { get; set; } = new List<InflatorProcessConfig>();
    }
    
    public class InflatorProcessConfig
    {
        [DisplayName("启用")]
        public bool Enable { get; set; }
        [DisplayName("工艺名称")]
        public string ProcessName { get; set; }
        [DisplayName("工艺步骤")] 
        public List<InflatorStepConfig> StepConfigs { get; set; } = new List<InflatorStepConfig>();
    }

    public class InflatorStepConfig
    {
        [DisplayName("启用")]
        public bool Enable { get; set; }
        [DisplayName("阶段名称")]
        public string StepName { get; set; }
        [DisplayName("压力值")]
        public int Press { get; set; } = 100;
        [DisplayName("压力上限")]
        public int PressMax { get; set; } = 0;
        [DisplayName("压力下限")]
        public int PressMin { get; set; } = 0;
        [DisplayName("压力补偿值")]
        public int PreeOffset { get; set; }
        [DisplayName("充/放时间")]
        public int PressTime { get; set; } = 300;
  
    }
}
