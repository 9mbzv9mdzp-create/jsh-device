using Communication.Configs;
using JSH.Device.Tools.PropertyGird;
using System;
using System.Collections.Generic;
using System.ComponentModel;
using System.ComponentModel.DataAnnotations;
using System.IO.Ports;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using CategoryAttribute = PropertyTools.DataAnnotations.CategoryAttribute;
using DisplayNameAttribute = PropertyTools.DataAnnotations.DisplayNameAttribute;
using BrowsableAttribute = PropertyTools.DataAnnotations.BrowsableAttribute;
using DescriptionAttribute = PropertyTools.DataAnnotations.DescriptionAttribute;
using PropertyTools.DataAnnotations;
using JSH.Device.Tools.Kafka;
using JSH.Device.Tools.MQTT;

namespace JSH.Device.Configs.OCVConfig
{
    public abstract class OCVConfigBase : ConfigBase
    {

        [Category("通信设置|PLC")]
        [DisplayName("PLC通信配置")]
        public SiemensConfig PLCConfig { get; set; }
        [Category("通信设置|上层通信")]
        [DisplayName("MES接口地址")]
        [Description("地址格式:https://192.168.11.10:7788")]
        [Browsable(false)]
        public string MESURL { get; set; }

        #region NG设置


        
        [Category("参数设置|NG参数")]
        [DisplayName("探针NG重复测试次数")]
        public int CellNGRepCount { get; set; } = 3;

        
        [Category("参数设置|NG参数")]
        [DisplayName("托盘NG重复测试次数")]
        [Browsable(false)]
        public int TrayNGRepCount { get; set; } = 3;
        [Category("参数设置|NG参数")]
        [DisplayName("通道NG上限")]
        [Browsable(false)]
        public int CellNGMax { get; set; } = 16;

        
        [Category("参数设置|NG参数")]
        [DisplayName("同一托盘内同值NG上限")]
        public int EqualValueNGMax { get; set; } = 5;
        [Category("参数设置|NG参数")]
        [DisplayName("温度极差上限")]
        public float TemperaturesNGMax { get; set; } = 3;
        [Category("参数设置|NG参数")]
        [DisplayName("每日通道累计NG（所有NG）报警次数")]
        public int ChannelNgLjCount { get; set; } = 10;

        [Category("参数设置|NG参数")]
        [DisplayName("下次 当前通道已累计NG次数每日清零时间")]
        public DateTime NextNowChannelNgLjCountDateTime { get; set; } = DateTime.Parse("2014-12-12 08:12:44");

        [Category("参数设置|NG参数")]
        [DisplayName("当前通道已累计NG次数每日清零时间")]
        public TimeSpan NowChannelNgLjCountDateTime { get; set; } = TimeSpan.Parse("20:00");



        [Category("参数设置|NG参数")]
        [DisplayName("指定时间内通道内阻连续NG累计次数")]
        [Browsable(false)]
        public int ChannelNgCountR { get; set; } = 10;
        [Category("参数设置|NG参数")]
        [DisplayName("指定时间内通道电压连续NG累计次数")]
        [Browsable(false)]
        public int ChannelNgCountV{ get; set; } = 10;
        [Category("参数设置|NG参数")]
        [DisplayName("指定时间内通道正极壳压连续NG累计次数")]
        [Browsable(false)]
        public int ChannelNgCountPV{ get; set; } = 10;
        [Category("参数设置|NG参数")]
        [DisplayName("指定时间内通道负极壳压连续NG累计次数")]
        [Browsable(false)]
        public int ChannelNgCountNV { get; set; } = 10;
        [Category("参数设置|NG参数")]
        [DisplayName("指定时间(单位：天)")]
        [Browsable(false)]
        public int day { get; set; } = 90;


        [Category("参数设置|NG参数")]
        [DisplayName("单盘通道内阻NG累计次数")]
        public int SigelChannelNgCountR { get; set; } = 10;
        [Category("参数设置|NG参数")]
        [DisplayName("单盘通道电压NG累计次数")]
        public int SigelChannelNgCountV { get; set; } = 10;
        [Category("参数设置|NG参数")]
        [DisplayName("单盘通道正极壳压NG累计次数")]
        public int SigelChannelNgCountPV { get; set; } = 10;
        [Category("参数设置|NG参数")]
        [DisplayName("单盘通道负极壳压NG累计次数")]
        public int SigelChannelNgCountNV { get; set; } = 10;

        #endregion
        #region 校准设置

        [Category("参数设置|校准参数")]
        [DisplayName("上次校准时间")]
        [PropertyTools.DataAnnotations.ReadOnly(true)]
        public DateTime LastMasterTime { get; set; } = DateTime.Parse("2014-12-12 08:12:44");
        [Category("参数设置|校准参数")]
        [DisplayName("启用校准1")]
        public bool EnableMaster1 { get; set; } = false;
        [Category("参数设置|校准参数")]
        [DisplayName("校准时间1")]
        public TimeSpan? MasterTime1 { get; set; } = TimeSpan.Parse("20:00");
        [Category("参数设置|校准参数")]
        [DisplayName("启用校准2")]
        public bool EnableMaster2 { get; set; } = false;
        [Category("参数设置|校准参数")]
        [DisplayName("校准时间2")]
        public TimeSpan? MasterTime2 { get; set; } = TimeSpan.Parse("08:00");

        [Category("参数设置|校准参数")]
        [DisplayName("记录校准时间1")]
        public string MasterTimeInsertTime1 { get; set; }//记录校准时间1 
        [Category("参数设置|校准参数")]
        [DisplayName("记录校准时间2")]
        public string MasterTimeInsertTime2 { get; set; }//记录校准时间2

        [DisplayName("校准NG重复测试次数")]
        [Category("参数设置|校准参数")]
        public int MasterNGCount { get; set; } = 3;
        [Category("参数设置|校准参数")]
        [DisplayName("校准自检重测启用")]
        public bool EnableCheck { get; set; }
        [DisplayName("校准自检重测次数")]
        [Category("参数设置|校准参数")]
        public int MasterRetestCount { get; set; } = 3;
        [DisplayName("校准自检内阻允许误差")]
        [Category("参数设置|校准参数")]
        public float MasterCheckSetR { get; set; } = 0.0015f;
        [DisplayName("校准自检电压允许误差")]
        [Category("参数设置|校准参数")]
        public float MasterCheckSetV { get; set; } = 0.0015f;
        [Role("校准盘条码")]
        [Category("参数设置|校准参数")]
        [DisplayName("校准盘编码")]
        public string MasterTrayCode { get; set; }
        [Role("清零盘条码")]
        [Category("参数设置|清零参数")]
        [DisplayName("清零盘编码")]
        public string ClearTrayCode { get; set; }
        [Category("参数设置|清零参数")]
        [DisplayName("清零盘通道")]
        [Browsable(false)]
        public int ClearChannel { get; set; }
        [Category("参数设置|清零参数")]
        [DisplayName("清零标准值")]
        public float ClearNormValue { get; set; }
        [Category("参数设置|校准参数")]
        [DisplayName("启用补偿值")]
        [Description("使用校准过之后计算的差值，标准值- 测量值 =补偿值；勾选之后读取内阻值时并加上补偿值。")]
        public bool EnableOffset { get; set; } 

        [Category("参数设置|校准参数")]
        [DisplayName("校准允许差值")]
        public float HandErrorSet { get; set; }

        [Category("参数设置|校准参数")]
        [DisplayName("校准次数")]
        public int MasterCheckCount { get; set; } = 10;

        [Category("参数设置|校准参数")]
        [DisplayName("左右允许差值")]
        [Browsable(false)]
        public float HandErrorSetLr { get; set; }
        [Category("参数设置|校准参数")]
        [DisplayName("左右手动补偿值")]
        [Browsable(false)]
        public float HandOffsetLr { get; set; }
        [Category("参数设置|校准参数")]
        [DisplayName("竖向允许差值")]
        [Browsable(false)]
        public float HandErrorSetOd { get; set; }
        [Category("参数设置|校准参数")]
        [DisplayName("竖向手动补偿值")]
        [Browsable(false)]
        public float HandOffsetOd { get; set; }
        #endregion

        #region 调度参数对应

        [Role("工艺配置")]
        [Category("参数设置")]
        [DisplayName("调度工艺与MES对应")]
        public List<FMSAndMESConfig> fmsandmesConfig { get; } = new List<FMSAndMESConfig>();

        public class FMSAndMESConfig
        {

            [Category("工艺配置|调度")]
            [DisplayName("调度工艺字段")]
            public string FMSCode { get; set; }
            [Category("工艺配置|MES")]
            [DisplayName("MES工艺字段")]
            public string MESCode { get; set; }

            [Category("工艺配置|是否上传中位K")]
            [DisplayName("是否上传")]
            public bool isMK { get; set; }

        }
        #endregion

        #region C公司集中监控

        [Role("监控上传设置")]
        [Category("通信设置|状态上传设置")]
        [DisplayName("状态上传设置")]
        public List<CStatusUploadConfig> CStatusUploadConfigs { get; set; } = new List<CStatusUploadConfig>();

        [Category("通信设置|状态上传设置")]
        [DisplayName("状态上传设置MQTT")]
        public MQTTConfig QTTConfig { get; set; }
        #endregion

        [Category("通信设置|同步用户权限")]
        [DisplayName("启用同步用户权限时间（需重启程序）")]
        public bool EnableSyncUserRole { get; set; } = false;
        [Category("通信设置|同步用户权限")]
        [DisplayName("同步用户权限时间间隔(小时)")]
        public int TimeToGetUserRole { get; set; } = 1;
    }

}
