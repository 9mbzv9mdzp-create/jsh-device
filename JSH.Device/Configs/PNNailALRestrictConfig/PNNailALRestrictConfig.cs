using Communication.Configs;
using JSH.Device.Tools.ScannerBase;
using System;
using System.Collections.Generic;
using System.ComponentModel;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace JSH.Device.Configs.PNNailALRestrictConfig
{
    public class PNNailALRestrictConfig:ConfigBase
    {
        #region 通讯配置

        [Category("通信设置|PLC")]
        [DisplayName("插钉PLC通信配置")]
        public SiemensConfig PLCPNConfig { get; set; }

        [Category("通信设置|PLC")]
        [DisplayName("拔钉PLC通信配置")]
        public SiemensConfig PLCUNConfig { get; set; }

        [Category("通信设置|PLC")]
        [DisplayName("拘束PLC通信配置")]
        public SiemensConfig PLCJSConfig { get; set; }

        [Category("通信设置|UPS")]
        [DisplayName("UPS通讯配置")]
        public SerialConfig UPSConfig { get; set; }
        #region 扫码枪

        [Category("通信设置|托盘读码器")]
        [DisplayName("插钉读码器通信配置")]
        public ModelbusConfig TraycodeReaderPNConfig { get; set; }
        [Category("通信设置|托盘读码器")]
        [DisplayName("拔钉读码器通信配置")]
        public ModelbusConfig TraycodeReaderUNConfig { get; set; }
        [Category("通信设置|托盘读码器")]
        [DisplayName("加拘读码器通信配置")]
        public ModelbusConfig TraycodeReaderARConfig { get; set; }
        [Category("通信设置|托盘读码器")]
        [DisplayName("解拘读码器通信配置")]
        public ModelbusConfig TraycodeReaderLRConfig { get; set; }
        #endregion

        [Category("通信设置|上层通信")]
        [DisplayName("MES接口地址")]
        [Description("地址格式:https://192.168.11.10:7788")]
        public string MESURL { get; set; }
        [Category("通信设置|上层通信")]
        [DisplayName("离线模式")]
        public bool OfflineMode { get; set; }

        #endregion

        #region 基础配置

        [Category("基础配置|测试配置")]
        [DisplayName("托盘电池总数")]
        public int ChannelCount { get; set; }

        [Category("基础设置|托盘条码")]
        [DisplayName("插钉托盘条码")]
        public string TrayCodePN { get; set; }
        [Category("基础设置|托盘条码")]
        [DisplayName("拔钉托盘条码")]
        public string TrayCodeUN { get; set; }
        [Category("基础设置|托盘条码")]
        [DisplayName("加拘托盘条码")]
        public string TrayCodeAR { get; set; }
        [Category("基础设置|托盘条码")]
        [DisplayName("解拘托盘条码")]
        public string TrayCodeLR { get; set; }
        #endregion
    }
}
