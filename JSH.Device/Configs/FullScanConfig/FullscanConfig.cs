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
        [Category("通信设置|设置")]
        [DisplayName("勾选面扫，不勾选对角校验")]
        public bool IsFullscan { get; set; } = true;

        [Category("通信设置|托盘读码器")]
        [DisplayName("托盘读码器通信配置")]
        public ModelbusConfig TraycodeReaderConfig { get; set; }

        [Category("通信设置|面扫校验")]
        [DisplayName("面扫校验电芯通信配置")]
        public TCPConfig FullscanReaderConfig { get; set; }




        [Category("通信设置|对角校验")]
        [DisplayName("对角校验电芯扫码枪1")]
        public TCPConfig AngleScanConfig1 { get; set; }

        [Category("通信设置|对角校验")]
        [DisplayName("对角校验电芯扫码枪2")]
        public TCPConfig AngleScanConfig2 { get; set; }
        [Category("通信设置|对角校验")]
        [DisplayName("对角校验电芯扫码枪3")]
        public TCPConfig AngleScanConfig3 { get; set; }
        [Category("通信设置|对角校验")]
        [DisplayName("对角校验电芯扫码枪4")]
        public TCPConfig AngleScanConfig4 { get; set; }



        [Category("参数设置|通用设置")]
        [DisplayName("校验电池总数")]
        public int ChannelCount { get; set; } = 36;

        [Category("参数设置|面扫设置")]
        [DisplayName("面扫允许校验失败数量（包含）")]
        public int FSAllowCheckNGCount { get; set; } = 1;


        [Category("参数设置|面扫设置")]
        [DisplayName("面扫允许扫码失败数量（包含）")]
        public int FSAllowScanNGCount { get; set; } = 3;

        [Category("参数设置|系统设置")]
        [DisplayName("离线模式")]
        public bool OfflineMode { get; set; }

        [Browsable(false)]
        public string TrayCode { get; set; }
    }
}
