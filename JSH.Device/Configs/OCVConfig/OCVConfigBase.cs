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
        public int CellNGMax { get; set; } = 16;
        [Category("参数设置|NG参数")]
        [DisplayName("同值NG上限")]
        public int EqualValueNGMax { get; set; } = 5;
        [Category("参数设置|NG参数")]
        [DisplayName("温度极差上限")]
        public float TemperaturesNGMax { get; set; } = 3;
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

        [Browsable(false)]
        public string MasterTimeInsertTime1 { get; set; }//记录校准时间1 
        [Browsable(false)]
        public string MasterTimeInsertTime2 { get; set; }//记录校准时间2

        [DisplayName("校准NG重复测试次数")]
        [Category("参数设置|校准参数")]
        public int MasterNGCount { get; set; } = 3;
        [DisplayName("校准自检重测次数")]
        [Category("参数设置|校准参数")]
        public int MasterRetestCount { get; set; } = 3;
        [DisplayName("校准自检数据允许误差")]
        [Category("参数设置|校准参数")]
        public float MasterCheckSet { get; set; } = 0.0015f;
        [Category("参数设置|校准参数")]
        [DisplayName("校准盘编码")]
        public string MasterTrayCode { get; set; }
        [Category("参数设置|清零参数")]
        [DisplayName("清零盘编码")]
        public string ClearTrayCode { get; set; }
        [Category("参数设置|清零参数")]
        [DisplayName("清零盘通道")]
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
    }
}
