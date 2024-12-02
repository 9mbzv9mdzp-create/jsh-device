using Communication.Configs;
using Communication.DataAnnotations;
using JSH.Device.Tools.PropertyGird;
using System;
using System.Collections.Generic;
using System.ComponentModel;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace JSH.Device.Configs.OCVConfig
{
    public class HandleOCVConfig : OCVConfigBase
    {
        #region 通讯设置

 

        [Category("通信设置|COM口")]
        [DisplayName("电池温度表-COM")]
        public SerialConfig CellTemperatureCOM { get; set; }
  

        #endregion

      
        [Category("通信设置|LAN口表")]
        [DisplayName("电压表通讯")]
        public TCPClientConfig VoltaMeterConfig { get; set; }
        [Category("通信设置|LAN口表")]
        [DisplayName("电压表正极壳压通讯")]
        public TCPClientConfig VoltaPMeterConfig { get; set; }
        [Category("通信设置|LAN口表")]
        [DisplayName("电压表负极壳压通讯")]
        public TCPClientConfig VoltaNMeterConfig { get; set; }
        [Category("通信设置|LAN口表")]
        [DisplayName("内阻表通讯")]
        public TCPClientConfig ResistanceMeterConfig { get; set; }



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
        public RangedFloat CellTMinMax { get; set; } = new RangedFloat() { maxValue = 27f, minValue = 30.5f };
        #endregion
    }
}
