using ApiHandle.Models;
using Communication.Configs;
using JSH.Device.Tools.PropertyGird;
using System;
using System.Collections.Generic;
using System.ComponentModel;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace JSH.Device.Configs.OCVConfig
{
    public class AutoOCVConfig : OCVConfigBase
    {
        #region 通讯设置


        [Category("通信设置|COM口")]
        [DisplayName("切换板-COM")]
        public SerialConfig SwitchboardCOM { get; set; }

        [Category("通信设置|COM口")]
        [DisplayName("电池温度表-COM")]
        public SerialConfig CellTemperatureCOM { get; set; }
        [Category("通信设置|COM口")]
        [DisplayName("环境温度表-COM")]
        public SerialConfig EnvTemperatureCOM { get; set; }

        [Category("通信设置|LAN口")]
        [DisplayName("电压表通讯")]
        public TCPClientConfig VoltaMeterConfig { get; set; }
        [Category("通信设置|LAN口")]
        [DisplayName("电压表正极壳压通讯")]
        public TCPClientConfig VoltaPMeterConfig { get; set; }
        [Category("通信设置|LAN口")]
        [DisplayName("电压表负极壳压通讯")]
        public TCPClientConfig VoltaNMeterConfig { get; set; }
        [Category("通信设置|LAN口")]
        [DisplayName("内阻表通讯")]
        public TCPClientConfig ResistanceMeterConfig { get; set; }
        [Category("通信设置|LAN口")]
        [DisplayName("扫码枪通讯")]

        public ModelbusConfig TraycodeReaderConfig { get; set; }

        #endregion

        [Category("MSA|MSA设置")]
        [DisplayName("启用MSA")]
        public bool EnableMSA { get; set; }
        [Category("MSA|MSA设置")]
        [DisplayName("MSA测试次数")]
        public int MSACount { get; set; }
        [Category("基础设置|换型配置")]
        [DisplayName("屏蔽通道(排)")]
        public string ShieldChannel { get; set; }
        [Category("基础设置|换型配置")]
        [DisplayName("开启换型")]
        public bool EnableChangeModel { get; set; }


        [Category("基础设置|换型配置")]
        [DisplayName("托盘电池总数")]
        public int ChannelCount { get; set; }
        [Category("基础设置|测试配置")]
        [DisplayName("托盘条码")]
        public string Traycode { get; set; }
        [Category("基础设置|切换板配置")]
        [DisplayName("切换板使用次数")]
        public int SwitchboardCount { get; set; }
        [Category("基础设置|切换板配置")]
        [DisplayName("切换板寿命上限")]
        public int SwitchboardLife { get; set; }

        #region 上下限设置
        [Category("参数设置|条码校验")]
        [DisplayName("电芯条码长度")]
        public int BatteryCodeLength { get; set; } = 24;

        [Category("参数设置|上下限")]
        [DisplayName("极柱电压最小最大值(Vm)")]
        public RangedFloat VMinMax { get; set; } = new RangedFloat() { maxValue = 3200, minValue = 2000 };

        [Category("参数设置|上下限")]
        [DisplayName("正极壳体最小最大值(Vm)")]
        public RangedFloat PVMinMax { get; set; } = new RangedFloat() { maxValue = 3200, minValue = 2000 };

        [Category("参数设置|上下限")]
        [DisplayName("负极壳体最小最大值(Vm)")]
        public RangedFloat NVMinMax { get; set; } = new RangedFloat() { maxValue = 3200, minValue = 2000 };

        [Category("参数设置|上下限")]
        [DisplayName("内阻最小最大值(mΩ)")]
        public RangedFloat IMinMax { get; set; } = new RangedFloat() { maxValue = 0.6f, minValue = 1.5f };
        [Category("参数设置|上下限")]
        [DisplayName("电池温度最小最大值(℃)")]
        public RangedFloat CellTMinMax { get; set; } = new RangedFloat() { maxValue = 20f, minValue = 30.5f };
        [Category("参数设置|上下限")]
        [DisplayName("环境温度最小最大值(℃)")]
        public RangedFloat EnvCellTMinMax { get; set; } = new RangedFloat() { maxValue = 20f, minValue = 30.5f };




        [Category("参数设置|MES上传数据")]
        [DisplayName("启用上传")]
        public bool EnableMes { get; set; }
        [Category("参数设置|MES上传数据")]
        [DisplayName("MES上传参数")]
        public MessPara MessPara { get; set; }
        #endregion

    }
}
