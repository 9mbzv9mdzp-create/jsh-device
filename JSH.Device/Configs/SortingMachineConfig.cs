using Communication;
using Communication.Configs;
using Mysqlx.Expr;
using JSH.Device.Tools.PropertyGird;
using PropertyTools.DataAnnotations;
using System;
using System.Collections.Generic;
using Communication.DataAnnotations;
using BrowsableAttribute = PropertyTools.DataAnnotations.BrowsableAttribute;
using CategoryAttribute = System.ComponentModel.CategoryAttribute;
using DescriptionAttribute = PropertyTools.DataAnnotations.DescriptionAttribute;
using DisplayNameAttribute = PropertyTools.DataAnnotations.DisplayNameAttribute;
using JSH.Device.View;
using DataBase.Entity;

namespace JSH.Device.Configs
{
    public class SortingMachineConfig : ConfigBase
    {
        #region 通信设置  

        [Role("通信设置")]
        [Category("通信设置|PLC")]
        [DisplayName("PLC通信配置")]
        public SiemensConfig PLCConfig { get; set; }
        [Category("通信设置|PLC")]
        [DisplayName("PLC类型配置")]
        [Browsable(false)]
        //[BindID]
        public int PlcBindId { get; set; }

        [Category("通信设置|读码器")]
        [DisplayName("注塑盘3读码器通信配置")]
        public TCPClientConfig TraycodeReaderConfig3 { get; set; }
        [Category("通信设置|读码器")]
        [DisplayName("拘束盘4读码器通信配置")]
        public TCPClientConfig TraycodeReaderConfig4 { get; set; }
        [Category("通信设置|读码器")]
        [DisplayName("复测盘1读码器通信配置")]
        public TCPClientConfig TraycodeReaderConfig1 { get; set; }

        #endregion

        #region 基础设置
        [Role("基础设置")]
        [Category("基础设置|测试配置")]
        [DisplayName("离线模式")]
        public bool OfflineMode { get; set; }
 
        [Category("基础设置|测试配置")]
        [DisplayName("托盘每行电池总数")]
        public int ChannelRowCount { get; set; }
        [Category("基础设置|测试配置")]
        [DisplayName("托盘电池行数")]
        public int ChannelRowNum { get; set; } = 2;
        [Browsable(false)]
        public int ChannelCount { get { return ChannelRowNum * ChannelRowCount; } }
        [Category("基础设置|测试配置")]
        [DisplayName("夹爪数量")]
        public int ClawCount { get; set; }
        [Category("基础设置|测试配置")]
        [DisplayName("设备工序")]
        [Browsable(false)]
        public string Operation { get; set; }
        [Category("基础设置|测试配置")]
        [DisplayName("异常工序")]
        [Browsable(false)]
        public string AbnormalOperation { get; set; }
        [Category("基础设置|测试配置")]
        [DisplayName("扫码读取位数")]
        public int BitRead { get; set; } = 24;
        [Category("基础设置|测试配置")]
        [DisplayName("扫码前缀")]
        public string IncludeStr { get; set; }

        [Category("基础设置|测试配置")]
        [DisplayName("组盘历史保留天数")]
        public int HistoricalGroupDiskDayNum { get; set; } = 90;
        [Category("基础设置|测试配置")]
        [DisplayName("产量同步间隔")]
        [Browsable(false)]
        public int ProductionSyncInterval { get; set; } = 3;

        [Category("基础设置|托盘设置")]
        [DisplayName("拘束拆盘位托盘状态(工序)")]
        [Browsable(true)]
        public string TrayStatusString { get; set; }

        [Category("基础设置|托盘设置")]
        [DisplayName("拘束拆盘位电芯状态码(OK),其余复测")]
        public string CodeOKStatusString { get; set; }

        #endregion

        #region mes参数
        //[Role("参数设置")]
        //[Category("参数设置|mes参数")]
        //[DisplayName("MES接口地址")]
        //[Description("地址格式:https://192.168.11.10:7788")]
        //public string MESURL { get; set; }

        //[Category("参数设置|mes参数")]
        //[DisplayName("站点")]
        //public string Site { get; set; }

        //[Category("参数设置|mes参数")]
        //[DisplayName("设备编号")]
        //public string ResourceNo { get; set; }

        //[Category("参数设置|mes参数")]
        //[DisplayName("操作人")]
        //public string DcUser { get; set; }

        [Category("参数设置|接口参数设置")]
        [DisplayName("接口参数配置")]
        [Button("接口参数配置", nameof(OpenDataTable), null, typeof(sys_mes_config_table))]
        public int InterfaceConfig { get; set; }


        #endregion

        #region WCS参数

        [Category("参数设置|WCS参数")]
        [DisplayName("工厂编码")]
        [Browsable(false)]
        public string SiteCode { get; set; }

        [Category("参数设置|WCS参数")]
        [DisplayName("产线编码")]
        [Browsable(false)]
        public string WCSLineCode { get; set; }

        [Category("参数设置|WCS参数")]
        [DisplayName("设备编码")]
        [Browsable(false)]
        public string EquipNum { get; set; }

        [Category("参数设置|WCS参数")]
        [DisplayName("离线模式")]
        [Browsable(false)]
        public bool WCSOfflineMode { get; set; }

        [Category("通信设置|PLC")]
        [DisplayName("读取报警地址")]
        public string ReadAlarmAddress { get; set; } = "DB150.64";
        #endregion

        [Category("参数设置|FMS参数")]
        [DisplayName("离线模式")]
        [Browsable(false)]
        public bool FMSOfflineMode { get; set; }

        [Browsable(false)]
        public override Type ViewType { get => typeof(SortingMachineView); }
    }
}
