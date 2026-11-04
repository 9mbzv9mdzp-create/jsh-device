using Communication.Configs;
using Communication.DataAnnotations;
using DataBase.Entity;
using JSH.Device.Tools.Kafka;
using JSH.Device.Tools.MQTT;
using JSH.Device.Tools.PropertyGird;
using PropertyTools.DataAnnotations;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace JSH.Device.Configs
{
    public abstract class OCVConfigBase : ConfigBase
    {

        [Category("通信设置|PLC")]
        [DisplayName("PLC通信配置")]
        public ModelbusConfig PLCConfig { get; set; }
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
        [DisplayName("当前通道已累计NG次数每日清零时间")]
        public TimeSpan NowChannelNgLjCountDateTime { get; set; } = TimeSpan.Parse("20:00");



        [Category("参数设置|NG参数")]
        [DisplayName("指定时间内通道内阻连续NG累计次数")]
        [Browsable(false)]
        public int ChannelNgCountR { get; set; } = 10;
        [Category("参数设置|NG参数")]
        [DisplayName("指定时间内通道电压连续NG累计次数")]
        [Browsable(false)]
        public int ChannelNgCountV { get; set; } = 10;
        [Category("参数设置|NG参数")]
        [DisplayName("指定时间内通道正极壳压连续NG累计次数")]
        [Browsable(false)]
        public int ChannelNgCountPV { get; set; } = 10;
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



        [DisplayName("校准NG重复测试次数")]
        [Category("参数设置|校准参数")]
        public int MasterNGCount { get; set; } = 3;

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
    }
    public class OCVTestConfig : OCVConfigBase
    {
        [Role("规格设置")]
        [Category("配方设置")]
        [DisplayName("电池规格参数配置")]
        public List<FormulaConfig> OCVConfigs { get; set; } = new List<FormulaConfig>() { };
        [Role("接口参数配置")]
        [Category("接口参数设置")]
        [Button("接口参数配置", nameof(OpenDataTable), null, typeof(sys_mes_config_table))]
        public int InterfaceConfig { get; set; }

        [Role("校准工装参数配置")]
        [Category("标准设置")]
        [Button("校准工装标准值配置", nameof(OpenDataTable), null, typeof(wcs_autoocv_master))]
        public int NormValueConfig { get; set; }
        #region 通讯设置

        [Role("通讯串口配置")]
        [Category("通信设置|串口")]
        [DisplayName("切换板1")]
        public SerialConfig SwitchboardCOM { get; set; }
        [Role("通讯IP配置")]
        [Category("通信设置|LAN口")]
        [DisplayName("电池温度表1")]
        public TCPClientConfig CellTemperatureConfig { get; set; }
        [Role("通讯IP配置")]
        [Category("通信设置|LAN口")]
        [DisplayName("内阻表")]
        public TCPClientConfig ResistanceMeterConfig { get; set; }
        [Role("通讯IP配置")]
        [Category("通信设置|LAN口")]
        [DisplayName("扫码枪")]

        public TCPClientConfig TraycodeReaderConfig { get; set; }

        #endregion
        #region MSA设置
        [Category("MSA|MSA设置")]
        [DisplayName("启用MSA")]
        public bool EnableMSA { get; set; }
        [Category("MSA|MSA设置")]
        [DisplayName("MSA测试次数")]
        public int MSACount { get; set; }
        #endregion

        #region 基础设置 
        [Category("基础设置|测试配置")]
        [DisplayName("托盘电池总数")]
        public int ChannelCount { get; set; }

        [Category("基础设置|测试配置")]
        [DisplayName("OCV2状态")]
        public int OCV2 { get; set; }

        [Category("基础设置|切换板配置")]
        [DisplayName("切换板寿命上限")]
        public int SwitchboardLife { get; set; }

        [Category("基础设置|探针配置")]
        [DisplayName("探针使用次数上限")]
        public int NeedleCountLife { get; set; }
        #endregion

        #region 上下限设置 
        public class FormulaConfig
        {
            [Category("规格配置|电池规格")]
            [DisplayName("规格")]
            public string CellType { get; set; }
            [Category("规格配置|电池操作")]
            [DisplayName("电池操作")]
            public string Operation { get; set; }
            [Category("参数设置|OCV上下限")]
            [DisplayName("极柱电压最小最大值(V)")]
            public RangedFloat VMinMaxOCV { get; set; } = new RangedFloat(2000, 3200);

            [Category("参数设置|OCV上下限")]
            [DisplayName("内阻最小最大值(mΩ)")]
            public RangedFloat IMinMaxOCV { get; set; } = new RangedFloat(1.5f, 0.6f);
            [Category("参数设置|OCV上下限")]
            [DisplayName("电池温度最小最大值(℃)")]
            public RangedFloat CellTMinMaxOCV { get; set; } = new RangedFloat(30.5f, 20f);
            [Category("参数设置|OCV上下限")]
            [DisplayName("环境温度最小最大值(℃)")]
            public RangedFloat EnvCellTMinMaxOCV { get; set; } = new RangedFloat(30.5f, 20f);

        }


        [Category("参数设置|MES上传数据")]
        [DisplayName("启用上传")]
        public bool EnableMes { get; set; }

        [Category("参数设置|FMS获取数据")]
        [DisplayName("启用获取")]
        public bool EnableFMS { get; set; }
        //[Category("参数设置|MES上传数据")]
        //[DisplayName("MES上传参数")]
        //[Browsable(false)]
        //public MessPara MessPara { get; set; }
        #endregion

        #region 校准手动补偿
        [Role("内阻补偿")]
        [Category("内阻补偿|内阻补偿")]
        [DisplayName("1通道补偿")]
        public float Offset1 { get; set; }
        [Role("内阻补偿")]
        [Category("内阻补偿|内阻补偿")]
        [DisplayName("2通道补偿")]
        public float Offset2 { get; set; }
        [Role("内阻补偿")]
        [Category("内阻补偿|内阻补偿")]
        [DisplayName("3通道补偿")]
        public float Offset3 { get; set; }
        [Role("内阻补偿")]
        [Category("内阻补偿|内阻补偿")]
        [DisplayName("4通道补偿")]
        public float Offset4 { get; set; }
        [Role("内阻补偿")]
        [Category("内阻补偿|内阻补偿")]
        [DisplayName("5通道补偿")]
        public float Offset5 { get; set; }
        [Role("内阻补偿")]
        [Category("内阻补偿|内阻补偿")]
        [DisplayName("6通道补偿")]
        public float Offset6 { get; set; }
        [Role("内阻补偿")]
        [Category("内阻补偿|内阻补偿")]
        [DisplayName("7通道补偿")]
        public float Offset7 { get; set; }
        [Role("内阻补偿")]
        [Category("内阻补偿|内阻补偿")]
        [DisplayName("8通道补偿")]
        public float Offset8 { get; set; }
        [Role("内阻补偿")]
        [Category("内阻补偿|内阻补偿")]
        [DisplayName("9通道补偿")]
        public float Offset9 { get; set; }
        [Role("内阻补偿")]
        [Category("内阻补偿|内阻补偿")]
        [DisplayName("10通道补偿")]
        public float Offset10 { get; set; }
        [Role("内阻补偿")]
        [Category("内阻补偿|内阻补偿")]
        [DisplayName("11通道补偿")]
        public float Offset11 { get; set; }
        [Role("内阻补偿")]
        [Category("内阻补偿|内阻补偿")]
        [DisplayName("12通道补偿")]
        public float Offset12 { get; set; }
        [Role("内阻补偿")]
        [Category("内阻补偿|内阻补偿")]
        [DisplayName("13通道补偿")]
        public float Offset13 { get; set; }
        [Role("内阻补偿")]
        [Category("内阻补偿|内阻补偿")]
        [DisplayName("14通道补偿")]
        public float Offset14 { get; set; }
        [Role("内阻补偿")]
        [Category("内阻补偿|内阻补偿")]
        [DisplayName("15通道补偿")]
        public float Offset15 { get; set; }
        [Role("内阻补偿")]
        [Category("内阻补偿|内阻补偿")]
        [DisplayName("16通道补偿")]
        public float Offset16 { get; set; }
        [Role("内阻补偿")]
        [Category("内阻补偿|内阻补偿")]
        [DisplayName("17通道补偿")]
        public float Offset17 { get; set; }
        [Role("内阻补偿")]
        [Category("内阻补偿|内阻补偿")]
        [DisplayName("18通道补偿")]
        public float Offset18 { get; set; }
        [Role("内阻补偿")]
        [Category("内阻补偿|内阻补偿")]
        [DisplayName("19通道补偿")]
        public float Offset19 { get; set; }
        [Role("内阻补偿")]
        [Category("内阻补偿|内阻补偿")]
        [DisplayName("20通道补偿")]
        public float Offset20 { get; set; }
        [Role("内阻补偿")]
        [Category("内阻补偿|内阻补偿")]
        [DisplayName("21通道补偿")]
        public float Offset21 { get; set; }
        [Role("内阻补偿")]
        [Category("内阻补偿|内阻补偿")]
        [DisplayName("22通道补偿")]
        public float Offset22 { get; set; }
        [Role("内阻补偿")]
        [Category("内阻补偿|内阻补偿")]
        [DisplayName("23通道补偿")]
        public float Offset23 { get; set; }
        [Role("内阻补偿")]
        [Category("内阻补偿|内阻补偿")]
        [DisplayName("24通道补偿")]
        public float Offset24 { get; set; }
        [Role("内阻补偿")]
        [Category("内阻补偿|内阻补偿")]
        [DisplayName("25通道补偿")]
        public float Offset25 { get; set; }
        [Role("内阻补偿")]
        [Category("内阻补偿|内阻补偿")]
        [DisplayName("26通道补偿")]
        public float Offset26 { get; set; }
        [Role("内阻补偿")]
        [Category("内阻补偿|内阻补偿")]
        [DisplayName("27通道补偿")]
        public float Offset27 { get; set; }
        [Role("内阻补偿")]
        [Category("内阻补偿|内阻补偿")]
        [DisplayName("28通道补偿")]
        public float Offset28 { get; set; }
        [Role("内阻补偿")]
        [Category("内阻补偿|内阻补偿")]
        [DisplayName("29通道补偿")]
        public float Offset29 { get; set; }
        [Role("内阻补偿")]
        [Category("内阻补偿|内阻补偿")]
        [DisplayName("30通道补偿")]
        public float Offset30 { get; set; }
        [Role("内阻补偿")]
        [Category("内阻补偿|内阻补偿")]
        [DisplayName("31通道补偿")]
        public float Offset31 { get; set; }
        [Role("内阻补偿")]
        [Category("内阻补偿|内阻补偿")]
        [DisplayName("32通道补偿")]
        public float Offset32 { get; set; }
        [Role("内阻补偿")]
        [Category("内阻补偿|内阻补偿")]
        [DisplayName("33通道补偿")]
        public float Offset33 { get; set; }
        [Role("内阻补偿")]
        [Category("内阻补偿|内阻补偿")]
        [DisplayName("34通道补偿")]
        public float Offset34 { get; set; }
        [Role("内阻补偿")]
        [Category("内阻补偿|内阻补偿")]
        [DisplayName("35通道补偿")]
        public float Offset35 { get; set; }
        [Role("内阻补偿")]
        [Category("内阻补偿|内阻补偿")]
        [DisplayName("36通道补偿")]
        public float Offset36 { get; set; }
        [Role("内阻补偿")]
        [Category("内阻补偿|内阻补偿")]
        [DisplayName("37通道补偿")]
        public float Offset37 { get; set; }
        [Role("内阻补偿")]
        [Category("内阻补偿|内阻补偿")]
        [DisplayName("38通道补偿")]
        public float Offset38 { get; set; }
        [Role("内阻补偿")]
        [Category("内阻补偿|内阻补偿")]
        [DisplayName("39通道补偿")]
        public float Offset39 { get; set; }
        [Role("内阻补偿")]
        [Category("内阻补偿|内阻补偿")]
        [DisplayName("40通道补偿")]
        public float Offset40 { get; set; }
        [Role("内阻补偿")]
        [Category("内阻补偿|内阻补偿")]
        [DisplayName("41通道补偿")]
        public float Offset41 { get; set; }
        [Role("内阻补偿")]
        [Category("内阻补偿|内阻补偿")]
        [DisplayName("42通道补偿")]
        public float Offset42 { get; set; }
        [Role("内阻补偿")]
        [Category("内阻补偿|内阻补偿")]
        [DisplayName("43通道补偿")]
        public float Offset43 { get; set; }
        [Role("内阻补偿")]
        [Category("内阻补偿|内阻补偿")]
        [DisplayName("44通道补偿")]
        public float Offset44 { get; set; }
        [Role("内阻补偿")]
        [Category("内阻补偿|内阻补偿")]
        [DisplayName("45通道补偿")]
        public float Offset45 { get; set; }
        [Role("内阻补偿")]
        [Category("内阻补偿|内阻补偿")]
        [DisplayName("46通道补偿")]
        public float Offset46 { get; set; }
        [Role("内阻补偿")]
        [Category("内阻补偿|内阻补偿")]
        [DisplayName("47通道补偿")]
        public float Offset47 { get; set; }
        [Role("内阻补偿")]
        [Category("内阻补偿|内阻补偿")]
        [DisplayName("48通道补偿")]
        public float Offset48 { get; set; }
        #endregion
    }
}
