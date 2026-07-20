using ApiHandle.Models;
using Communication.Configs;
using Communication.DataAnnotations;
using JSH.Device.Tools.PropertyGird;
using JSH.Device.View;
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


        [PropertyTools.DataAnnotations.Role("这个是手动OCV的权限")]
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

        [Category("MSA|MSA设置")]
        [DisplayName("启用MSA")]
        public bool EnableMSA { get; set; }
        [Category("MSA|MSA设置")]
        [DisplayName("MSA测试次数")]
        public int MSACount { get; set; }

        #region 上下限设置
        [Category("参数设置|条码校验")]
        [DisplayName("电芯条码长度")]
        public int BatteryCodeLength { get; set; } = 24;

        [Category("参数设置|上下限")]
        [DisplayName("极柱电压最小最大值(Vm)")]
        public RangedFloat VMinMax { get; set; } = new RangedFloat() { MaxValue = 3200, MinValue = 2000 };

        [Category("参数设置|上下限")]
        [DisplayName("正极壳体最小最大值(Vm)")]
        public RangedFloat PVMinMax { get; set; } = new RangedFloat() { MaxValue = 3200, MinValue = 2000 };

        [Category("参数设置|上下限")]
        [DisplayName("负极壳体最小最大值(Vm)")]
        public RangedFloat NVMinMax { get; set; } = new RangedFloat() { MaxValue = 3200, MinValue = 2000 };

        [Category("参数设置|上下限")]
        [DisplayName("内阻最小最大值(mΩ)")]
        public RangedFloat IMinMax { get; set; } = new RangedFloat() { MaxValue = 0.6f, MinValue = 1.5f };
        [Category("参数设置|上下限")]
        [DisplayName("电池温度最小最大值(℃)")]
        public RangedFloat CellTMinMax { get; set; } = new RangedFloat() { MaxValue = 20f, MinValue = 30.5f };

        [Category("参数设置|校准清零")]
        [DisplayName("左右探针校准块条码")]
        public string MasterCodeLR { get; set; }
        [Category("参数设置|校准清零")]
        [DisplayName("左右探针清零块条码")]
        public string ClearCodeLR { get; set; }
        [Category("参数设置|校准清零")]
        [DisplayName("竖向探针校准块条码")]
        public string MasterCodeUD { get; set; }
        [Category("参数设置|校准清零")]
        [DisplayName("竖向探针清零块条码")]
        public string ClearCodeUD { get; set; }


        [Category("参数设置|校准块标准值")]
        [DisplayName("竖向探针校准标准值")]
        public float MasterStandardValueUR { get; set; }
        [Category("参数设置|校准块标准值")]
        [DisplayName("左右探针校准标准值")]
        public float MasterStandardValueLR { get; set; }


        [Category("参数设置|MES上传数据")]
        [DisplayName("启用上传")]
        public bool EnableMes { get; set; }
        [Category("参数设置|MES上传数据")]
        [DisplayName("MES上传参数")]
        public MessPara MessPara { get; set; }
        #endregion

        public override Type ViewType => typeof(HandleOVCView);
    }
}
