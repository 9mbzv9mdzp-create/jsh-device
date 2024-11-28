using Communication.Configs;
using Communication.DataAnnotations;
using JSH.Device.Tools.PropertyGird;
using PropertyTools.DataAnnotations;
using System;
using System.Collections.Generic; 
using System.ComponentModel.DataAnnotations;
using System.IO.Ports;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using DescriptionAttribute = PropertyTools.DataAnnotations.DescriptionAttribute;
using ReadOnlyAttribute = PropertyTools.DataAnnotations.ReadOnlyAttribute;

namespace JSH.Device.Configs.OCVConfig
{ 
    public abstract class OCVConfigBase: ConfigBase
    {
        #region 通讯设置
         
        [Category("通信设置|PLC")]
        [DisplayName("PLC通信配置")]
        public TCPConfig PLCConfig { get; set; }
  
        [Category("通信设置|读码器")]
        [DisplayName("读码器通信配置")]
        public TCPClientConfig BarcodeReaderConfig { get; set; }
    
        [Category("通信设置|COM口")] 
        [DisplayName("室温表-COM")]
        public SerialConfig EveTemperatureCOM { get; set; }

        [Category("通信设置|COM口")] 
        [DisplayName("电池温度-COM")]
        public SerialConfig CellTemperatureCOM { get; set; }


        [Category("通信设置|上层通信")]
        [DisplayName("WCS接口地址")]
        [Description("地址格式:https://192.168.11.10:7788")]

        public string WCSURL { get; set; }
        [Category("通信设置|上层通信")]
        [DisplayName("MES接口地址")]
        [Description("地址格式:https://192.168.11.10:7788")]
        public string MESURL { get; set; }

        #endregion

        #region 上下限设置


        [Category("参数设置|上下限")]
        [DisplayName("电压最小最大值(Vm)")]
        public RangedFloat VMinMax { get; set; } = new RangedFloat() { maxValue = 3200, minValue = 2000 }; 
        [Category("参数设置|上下限")]
        [DisplayName("内阻最小最大值(Ω)")]
        public RangedFloat IMinMax { get; set; } = new RangedFloat() { maxValue = 0.6f, minValue = 1.5f };
        [Category("参数设置|上下限")]
        [DisplayName("电池温度最小最大值(℃)")]
        public RangedFloat TMinMax { get; set; } = new RangedFloat() { maxValue = 27f, minValue = 30.5f };
        #endregion
        #region NG设置

  

        [Category("参数设置|NG参数")]
        [DisplayName("通道NG重复测试次数")]
        public int CellNGRepCount { get; set; } =3;

        [Category("参数设置|NG参数")]
        [DisplayName("托盘NG重复测试次数")]
        public int TrayNGRepCount { get; set; } = 3;
        [Category("参数设置|NG参数")]
        [DisplayName("通道NG上限")]
        public int CellNGMax { get; set; } = 16;
        #endregion
        #region 校准设置
         
        [Category("参数设置|校准参数")]
        [DisplayName("上次校准时间")]
        [ReadOnly(true)]
        public DateTime LastMasterTime { get; set; } = DateTime.Parse("2014-12-12 08:12:44");
        [Category("参数设置|校准参数")]
        [DisplayName("启用校准1")]
        public bool EnableMaster1 { get; set; } = false;
        [Category("参数设置|校准参数")]
        [DisplayName("校准时间1")]
        public TimeSpan MasterTime1 { get; set; } = TimeSpan.Parse("20:00");
        [Category("参数设置|校准参数")]
        [DisplayName("启用校准2")]
        public bool EnableMaster2 { get; set; } = false;
        [Category("参数设置|校准参数")]
        [DisplayName("校准时间2")]
        public TimeSpan MasterTime2 { get; set; } = TimeSpan.Parse("08:00");

        [Browsable(false)]
        public string MasterTimeInsertTime1 { get; set; }//记录校准时间1 
        [Browsable(false)]
        public string MasterTimeInsertTime2 { get; set; }//记录校准时间2

        [DisplayName("校准失败上限（超过上限后自动调取清零）")]
        [Category("参数设置|校准参数")]
        public int MasterNGCount { get; set; } = 3;
        [Category("参数设置|校准参数")]
        [DisplayName("校准盘编码")]
        public string MasterTrayCode { get; set; }
        [Category("参数设置|校准参数")]
        [DisplayName("清零盘编码")] 
        public string ClearTrayCode { get; set; }
        [Category("参数设置|校准参数")]
        [DisplayName("启用补偿值")]
        [Description("使用校准过之后计算的差值，标准值- 测量值 =补偿值；勾选之后读取内阻值时并加上补偿值。")]
        public bool EnableOffset { get; set; }
        #endregion
    }
}
