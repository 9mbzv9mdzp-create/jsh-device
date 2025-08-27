using ApiHandle.Models;
using Communication.Configs;
using Communication.DataAnnotations;
using DataBase.Entity;
using JSH.Device.Tools.PropertyGird;
using JSH.Device.View.InternalView;
using PropertyTools.DataAnnotations;
using System;
using System.Collections.Generic;
using System.ComponentModel;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using System.Windows;
using CategoryAttribute = PropertyTools.DataAnnotations.CategoryAttribute;
using DisplayNameAttribute = PropertyTools.DataAnnotations.DisplayNameAttribute;

namespace JSH.Device.Configs.OCVConfig
{
    public class AutoOCVConfig : OCVConfigBase
    {
        [Category("配方设置")]
        [DisplayName("电池规格参数配置")]
        public List<FormulaConfig> OCVConfigs { get; } = new List<FormulaConfig>()
        {
            new FormulaConfig()
            {
                 
            }
        };
        [Category("接口参数设置")]
        [Button("接口参数配置",nameof(OpenDataTable),null,typeof(sys_mes_config_table))]
        public int InterfaceConfig { get; set; }

        [Role("权限测试1")]
        public string roleTest { get; set; }
        [Role("权限测试2")]
        public string RoleTest2 { get; set; }
        [Role("权限测试3")]
        public string RoleTest3 { get; set; }
        [Role("权限测试4")]
        public string RoleTest4 { get; set; }
        [Role("权限测试5")]
        public string RoleTest5 { get; set; }
        [Role("权限测试6")]
        public string RoleTest6 { get; set; }
        [Role("权限测试7")]
        public string RoleTest7 { get; set; }
        [Role("权限测试8")]
        public string RoleTest8 { get; set; }
        [Role("权限测试9")]
        public string RoleTest9{ get; set; }
        [Role("权限测试10")]
        public string RoleTest10{ get; set; }
        [Role("权限测试11")]
        public string RoleTest11{ get; set; }
        [Role("权限测试12")]
        public string RoleTest12 { get; set; }

        #region 通讯设置


        [Category("通信设置|LAN口")]
        [DisplayName("切换板1")]
        public TCPClientConfig SwitchboardOneCOM { get; set; }
        [Category("通信设置|LAN口")]
        [DisplayName("切换板2")]
        public TCPClientConfig SwitchboardTwoCOM { get; set; }

        [Category("通信设置|LAN口")]
        [DisplayName("电池温度表")]
        public TCPClientConfig CellTemperatureCOM { get; set; }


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
        #region MSA设置
        [Category("MSA|MSA设置")]
        [DisplayName("启用MSA")]
        public bool EnableMSA { get; set; }
        [Category("MSA|MSA设置")]
        [DisplayName("MSA测试次数")]
        public int MSACount { get; set; }
        #endregion

        #region 基础设置
        [Category("基础设置|优率配置")]
        [DisplayName("极柱电压优率")]
        public int VQuality { get; set; } = 75;
        [Category("基础设置|优率配置")]
        [DisplayName("内阻优率")]
        public int IQuality { get; set; } = 75;
        [Category("基础设置|优率配置")]
        [DisplayName("正极壳体优率")]
        public int PVQuality { get; set; } = 75;
        [Category("基础设置|优率配置")]
        [DisplayName("负极壳体优率")]
        public int NVQuality { get; set; } = 75;

        [Category("基础设置|测试配置")]
        [DisplayName("开班自检设定值")]
        public float OpenCheckValue { get; set; } = 1;

        [Category("基础设置|测试配置")]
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
        [Category("基础设置|探针配置")]
        [DisplayName("探针使用次数上限")]
        public int NeedleCountLife { get; set; }
        #endregion

        #region 上下限设置 
        public class FormulaConfig
        {
            [Category("规格配置|电池规格")]
            [DisplayName("规格ID")]
            public int Id { get; set; }
            [Category("规格配置|电池操作")]
            [DisplayName("电池操作")]
            public string Operation { get; set; }
            [Category("参数设置|OCV1上下限")]
            [DisplayName("极柱电压最小最大值(Vm)")]
            public RangedFloat VMinMaxOCV1 { get; set; } = new RangedFloat() { maxValue = 3200, minValue = 2000 };

            [Category("参数设置|OCV1上下限")]
            [DisplayName("正极壳体最小最大值(Vm)")]
            public RangedFloat PVMinMaxOCV1 { get; set; } = new RangedFloat() { maxValue = 3200, minValue = 2000 };

            [Category("参数设置|OCV1上下限")]
            [DisplayName("负极壳体最小最大值(Vm)")]
            public RangedFloat NVMinMaxOCV1 { get; set; } = new RangedFloat() { maxValue = 3200, minValue = 2000 };

            [Category("参数设置|OCV1上下限")]
            [DisplayName("内阻最小最大值(mΩ)")]
            public RangedFloat IMinMaxOCV1 { get; set; } = new RangedFloat() { maxValue = 0.6f, minValue = 1.5f };
            [Category("参数设置|OCV1上下限")]
            [DisplayName("电池温度最小最大值(℃)")]
            public RangedFloat CellTMinMaxOCV1 { get; set; } = new RangedFloat() { maxValue = 20f, minValue = 30.5f };
            [Category("参数设置|OCV1上下限")]
            [DisplayName("环境温度最小最大值(℃)")]
            public RangedFloat EnvCellTMinMaxOCV1 { get; set; } = new RangedFloat() { maxValue = 20f, minValue = 30.5f };


            [Category("参数设置|OCV2上下限")]
            [DisplayName("极柱电压最小最大值(Vm)")]
            public RangedFloat VMinMaxOCV2 { get; set; } = new RangedFloat() { maxValue = 3200, minValue = 2000 };

            [Category("参数设置|OCV2上下限")]
            [DisplayName("正极壳体最小最大值(Vm)")]
            public RangedFloat PVMinMaxOCV2 { get; set; } = new RangedFloat() { maxValue = 3200, minValue = 2000 };

            [Category("参数设置|OCV2上下限")]
            [DisplayName("负极壳体最小最大值(Vm)")]
            public RangedFloat NVMinMaxOCV2 { get; set; } = new RangedFloat() { maxValue = 3200, minValue = 2000 };

            [Category("参数设置|OCV2上下限")]
            [DisplayName("内阻最小最大值(mΩ)")]
            public RangedFloat IMinMaxOCV2 { get; set; } = new RangedFloat() { maxValue = 0.6f, minValue = 1.5f };
            [Category("参数设置|OCV2上下限")]
            [DisplayName("电池温度最小最大值(℃)")]
            public RangedFloat CellTMinMaxOCV2 { get; set; } = new RangedFloat() { maxValue = 20f, minValue = 30.5f };
            [Category("参数设置|OCV2上下限")]
            [DisplayName("环境温度最小最大值(℃)")]
            public RangedFloat EnvCellTMinMaxOCV2 { get; set; } = new RangedFloat() { maxValue = 20f, minValue = 30.5f };


            [Category("参数设置|OCVB上下限")]
            [DisplayName("极柱电压最小最大值(Vm)")]
            public RangedFloat VMinMaxOCVB { get; set; } = new RangedFloat() { maxValue = 3200, minValue = 2000 };

            [Category("参数设置|OCVB上下限")]
            [DisplayName("正极壳体最小最大值(Vm)")]
            public RangedFloat PVMinMaxOCVB { get; set; } = new RangedFloat() { maxValue = 3200, minValue = 2000 };

            [Category("参数设置|OCVB上下限")]
            [DisplayName("负极壳体最小最大值(Vm)")]
            public RangedFloat NVMinMaxOCVB { get; set; } = new RangedFloat() { maxValue = 3200, minValue = 2000 };

            [Category("参数设置|OCVB上下限")]
            [DisplayName("内阻最小最大值(mΩ)")]
            public RangedFloat IMinMaxOCVB { get; set; } = new RangedFloat() { maxValue = 0.6f, minValue = 1.5f };
            [Category("参数设置|OCVB上下限")]
            [DisplayName("电池温度最小最大值(℃)")]
            public RangedFloat CellTMinMaxOCVB { get; set; } = new RangedFloat() { maxValue = 20f, minValue = 30.5f };
            [Category("参数设置|OCVB上下限")]
            [DisplayName("环境温度最小最大值(℃)")]
            public RangedFloat EnvCellTMinMaxOCVB { get; set; } = new RangedFloat() { maxValue = 20f, minValue = 30.5f };
        }


        [Category("参数设置|MES上传数据")]
        [DisplayName("启用上传")]
        public bool EnableMes { get; set; }
        [Category("参数设置|MES上传数据")]
        [DisplayName("MES上传参数")]
        public MessPara MessPara { get; set; } = new MessPara();
        #endregion

        #region 校准手动补偿
        [Category("内阻补偿|内阻补偿")]
        [DisplayName("1通道补偿")]
        public float Offset1 { get; set; }
        [Category("内阻补偿|内阻补偿")]
        [DisplayName("2通道补偿")]
        public float Offset2 { get; set; }
        [Category("内阻补偿|内阻补偿")]
        [DisplayName("3通道补偿")]
        public float Offset3 { get; set; }
        [Category("内阻补偿|内阻补偿")]
        [DisplayName("4通道补偿")]
        public float Offset4 { get; set; }
        [Category("内阻补偿|内阻补偿")]
        [DisplayName("5通道补偿")]
        public float Offset5 { get; set; }
        [Category("内阻补偿|内阻补偿")]
        [DisplayName("6通道补偿")]
        public float Offset6 { get; set; }
        [Category("内阻补偿|内阻补偿")]
        [DisplayName("7通道补偿")]
        public float Offset7 { get; set; }
        [Category("内阻补偿|内阻补偿")]
        [DisplayName("8通道补偿")]
        public float Offset8 { get; set; }
        [Category("内阻补偿|内阻补偿")]
        [DisplayName("9通道补偿")]
        public float Offset9 { get; set; }
        [Category("内阻补偿|内阻补偿")]
        [DisplayName("10通道补偿")]
        public float Offset10 { get; set; }
        [Category("内阻补偿|内阻补偿")]
        [DisplayName("11通道补偿")]
        public float Offset11 { get; set; }
        [Category("内阻补偿|内阻补偿")]
        [DisplayName("12通道补偿")]
        public float Offset12 { get; set; }
        [Category("内阻补偿|内阻补偿")]
        [DisplayName("13通道补偿")]
        public float Offset13 { get; set; }
        [Category("内阻补偿|内阻补偿")]
        [DisplayName("14通道补偿")]
        public float Offset14 { get; set; }
        [Category("内阻补偿|内阻补偿")]
        [DisplayName("15通道补偿")]
        public float Offset15 { get; set; }
        [Category("内阻补偿|内阻补偿")]
        [DisplayName("16通道补偿")]
        public float Offset16 { get; set; }
        [Category("内阻补偿|内阻补偿")]
        [DisplayName("17通道补偿")]
        public float Offset17 { get; set; }
        [Category("内阻补偿|内阻补偿")]
        [DisplayName("18通道补偿")]
        public float Offset18 { get; set; }
        [Category("内阻补偿|内阻补偿")]
        [DisplayName("19通道补偿")]
        public float Offset19 { get; set; }
        [Category("内阻补偿|内阻补偿")]
        [DisplayName("20通道补偿")]
        public float Offset20 { get; set; }
        [Category("内阻补偿|内阻补偿")]
        [DisplayName("21通道补偿")]
        public float Offset21 { get; set; }
        [Category("内阻补偿|内阻补偿")]
        [DisplayName("22通道补偿")]
        public float Offset22 { get; set; }
        [Category("内阻补偿|内阻补偿")]
        [DisplayName("23通道补偿")]
        public float Offset23 { get; set; }
        [Category("内阻补偿|内阻补偿")]
        [DisplayName("24通道补偿")]
        public float Offset24 { get; set; }
        [Category("内阻补偿|内阻补偿")]
        [DisplayName("25通道补偿")]
        public float Offset25 { get; set; }
        [Category("内阻补偿|内阻补偿")]
        [DisplayName("26通道补偿")]
        public float Offset26 { get; set; }
        [Category("内阻补偿|内阻补偿")]
        [DisplayName("27通道补偿")]
        public float Offset27 { get; set; }
        [Category("内阻补偿|内阻补偿")]
        [DisplayName("28通道补偿")]
        public float Offset28 { get; set; }
        [Category("内阻补偿|内阻补偿")]
        [DisplayName("29通道补偿")]
        public float Offset29 { get; set; }
        [Category("内阻补偿|内阻补偿")]
        [DisplayName("30通道补偿")]
        public float Offset30 { get; set; }
        [Category("内阻补偿|内阻补偿")]
        [DisplayName("31通道补偿")]
        public float Offset31 { get; set; }
        [Category("内阻补偿|内阻补偿")]
        [DisplayName("32通道补偿")]
        public float Offset32 { get; set; }
        [Category("内阻补偿|内阻补偿")]
        [DisplayName("33通道补偿")]
        public float Offset33 { get; set; }
        [Category("内阻补偿|内阻补偿")]
        [DisplayName("34通道补偿")]
        public float Offset34 { get; set; }
        [Category("内阻补偿|内阻补偿")]
        [DisplayName("35通道补偿")]
        public float Offset35 { get; set; }
        [Category("内阻补偿|内阻补偿")]
        [DisplayName("36通道补偿")]
        public float Offset36 { get; set; }
        [Category("内阻补偿|内阻补偿")]
        [DisplayName("37通道补偿")]
        public float Offset37 { get; set; }
        [Category("内阻补偿|内阻补偿")]
        [DisplayName("38通道补偿")]
        public float Offset38 { get; set; }
        [Category("内阻补偿|内阻补偿")]
        [DisplayName("39通道补偿")]
        public float Offset39 { get; set; }
        [Category("内阻补偿|内阻补偿")]
        [DisplayName("40通道补偿")]
        public float Offset40 { get; set; }
        [Category("内阻补偿|内阻补偿")]
        [DisplayName("41通道补偿")]
        public float Offset41 { get; set; }
        [Category("内阻补偿|内阻补偿")]
        [DisplayName("42通道补偿")]
        public float Offset42 { get; set; }
        [Category("内阻补偿|内阻补偿")]
        [DisplayName("43通道补偿")]
        public float Offset43 { get; set; }
        [Category("内阻补偿|内阻补偿")]
        [DisplayName("44通道补偿")]
        public float Offset44 { get; set; }
        [Category("内阻补偿|内阻补偿")]
        [DisplayName("45通道补偿")]
        public float Offset45 { get; set; }
        [Category("内阻补偿|内阻补偿")]
        [DisplayName("46通道补偿")]
        public float Offset46 { get; set; }
        [Category("内阻补偿|内阻补偿")]
        [DisplayName("47通道补偿")]
        public float Offset47 { get; set; }
        [Category("内阻补偿|内阻补偿")]
        [DisplayName("48通道补偿")]
        public float Offset48 { get; set; }
        #endregion


    }

}
