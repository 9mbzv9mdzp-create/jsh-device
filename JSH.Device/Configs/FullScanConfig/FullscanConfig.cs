using System;
using System.Collections.Generic;
using System.ComponentModel;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using Communication.Configs;
using JSH.Device.Tools.PropertyGird;

namespace JSH.Device.Configs.FullscanConfig
{
    public class FullscanConfig : ConfigBase
    {
        [Category("通信设置|PLC")]
        [DisplayName("PLC通信配置")] 
        public SiemensConfig PLCConfig { get; set; }


        [Category("通信设置|托盘读码器")]
        [DisplayName("托盘读码器通信配置")]
        public ModelbusConfig TraycodeReaderConfig { get; set; }

        [Category("通信设置|面扫校验")]
        [DisplayName("面扫校验电芯通信配置")]
        public TCPClientConfig FullscanReaderConfig2 { get; set; }
      

        

        [Category("参数设置|通用设置")]
        [DisplayName("校验电池总数")]
        public int ChannelCount { get; set; } = 36;

        [Category("参数设置|面扫设置")]
        [DisplayName("面扫允许校验失败数量")]
        public int FSAllowCheckNGCount { get; set; } = 0;

        [Category("参数设置|面扫设置")]
        [DisplayName("通道偏移使用加或减")]
        public bool EnableOffsetAdd { get; set; } = true;


        [Category("参数设置|面扫设置")]
        [DisplayName("面扫允许扫码失败数量（包含）")]
        public int FSAllowScanNGCount { get; set; } = 3;
        [Category("参数设置|面扫设置")]
        [DisplayName("面扫允许扫码重扫上限（包含）")]
        public int ScanNGRescanCount { get; set; } = 3;
        [Category("参数设置|面扫设置")]
        [DisplayName("整盘面扫允许扫码失败数量（包含）")]
        public int AllScanNGRescanCount { get; set; } = 6;

        [Category("参数设置|系统设置")]
        [DisplayName("离线模式")]
        public bool OfflineMode { get; set; }

        [Browsable(false)]
        public string TrayCode { get; set; }
    }
}
