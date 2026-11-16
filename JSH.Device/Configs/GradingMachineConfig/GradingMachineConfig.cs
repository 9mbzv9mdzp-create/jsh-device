using Communication.Configs;
using PropertyTools.DataAnnotations;
using System.Collections.Generic;

namespace JSH.Device.Configs.GradingMachineConfig
{
    /// <summary>
    /// 分档机配置：分档前(PLC1)+分档后(PLC2)双PLC，21把读码器(3+6+12)
    /// </summary>
    public class GradingMachineConfig : ConfigBase
    {
        #region 通信设置
        [Role("通信设置")]
        [Category("通信设置|PLC")]
        [DisplayName("分档前PLC通信配置")]
        public SiemensConfig PLCConfig { get; set; } = new SiemensConfig();

        [Category("通信设置|PLC")]
        [DisplayName("分档后PLC通信配置")]
        public SiemensConfig PLCConfig2 { get; set; } = new SiemensConfig();

        /// <summary>报警位区起始地址（按报警字典顺序连续读取，每字节8个报警位）    //2026-11-16</summary>
        [Category("通信设置|PLC")]
        [DisplayName("读取报警地址")]
        public string ReadAlarmAddress { get; set; } = "DB150.64";

        [Category("通信设置|上层通信")]
        [DisplayName("离线模式")]
        public bool OfflineMode { get; set; } = true;

        [DisplayName("离线模式启用扫码枪")]
        public bool EnableScan { get; set; } = true;
        #endregion

        #region 分档前电芯读码器(3把，每把读2个电芯)
        [Role("通信设置")]
        [Category("通信设置|分档前电芯读码器")]
        [DisplayName("分档前电芯读码器1")]
        public TCPClientConfig PreCellScanner1 { get; set; } = new TCPClientConfig();
        [Category("通信设置|分档前电芯读码器")]
        [DisplayName("分档前电芯读码器2")]
        public TCPClientConfig PreCellScanner2 { get; set; } = new TCPClientConfig();
        [Category("通信设置|分档前电芯读码器")]
        [DisplayName("分档前电芯读码器3")]
        public TCPClientConfig PreCellScanner3 { get; set; } = new TCPClientConfig();
        #endregion

        #region 分档后电芯读码器(6把=2组x3把，每把读2个电芯)
        [Category("通信设置|分档后电芯读码器")]
        [DisplayName("分档后电芯读码器1(组1)")]
        public TCPClientConfig PostCellScanner1 { get; set; } = new TCPClientConfig();
        [Category("通信设置|分档后电芯读码器")]
        [DisplayName("分档后电芯读码器2(组1)")]
        public TCPClientConfig PostCellScanner2 { get; set; } = new TCPClientConfig();
        [Category("通信设置|分档后电芯读码器")]
        [DisplayName("分档后电芯读码器3(组1)")]
        public TCPClientConfig PostCellScanner3 { get; set; } = new TCPClientConfig();
        [Category("通信设置|分档后电芯读码器")]
        [DisplayName("分档后电芯读码器4(组2)")]
        public TCPClientConfig PostCellScanner4 { get; set; } = new TCPClientConfig();
        [Category("通信设置|分档后电芯读码器")]
        [DisplayName("分档后电芯读码器5(组2)")]
        public TCPClientConfig PostCellScanner5 { get; set; } = new TCPClientConfig();
        [Category("通信设置|分档后电芯读码器")]
        [DisplayName("分档后电芯读码器6(组2)")]
        public TCPClientConfig PostCellScanner6 { get; set; } = new TCPClientConfig();
        #endregion

        #region 分档后托盘读码器(12把，每把读1个托盘)
        [Category("通信设置|分档后托盘读码器")]
        [DisplayName("托盘读码器1")]
        public TCPClientConfig TrayScanner01 { get; set; } = new TCPClientConfig();
        [Category("通信设置|分档后托盘读码器")]
        [DisplayName("托盘读码器2")]
        public TCPClientConfig TrayScanner02 { get; set; } = new TCPClientConfig();
        [Category("通信设置|分档后托盘读码器")]
        [DisplayName("托盘读码器3")]
        public TCPClientConfig TrayScanner03 { get; set; } = new TCPClientConfig();
        [Category("通信设置|分档后托盘读码器")]
        [DisplayName("托盘读码器4")]
        public TCPClientConfig TrayScanner04 { get; set; } = new TCPClientConfig();
        [Category("通信设置|分档后托盘读码器")]
        [DisplayName("托盘读码器5")]
        public TCPClientConfig TrayScanner05 { get; set; } = new TCPClientConfig();
        [Category("通信设置|分档后托盘读码器")]
        [DisplayName("托盘读码器6")]
        public TCPClientConfig TrayScanner06 { get; set; } = new TCPClientConfig();
        [Category("通信设置|分档后托盘读码器")]
        [DisplayName("托盘读码器7")]
        public TCPClientConfig TrayScanner07 { get; set; } = new TCPClientConfig();
        [Category("通信设置|分档后托盘读码器")]
        [DisplayName("托盘读码器8")]
        public TCPClientConfig TrayScanner08 { get; set; } = new TCPClientConfig();
        [Category("通信设置|分档后托盘读码器")]
        [DisplayName("托盘读码器9")]
        public TCPClientConfig TrayScanner09 { get; set; } = new TCPClientConfig();
        [Category("通信设置|分档后托盘读码器")]
        [DisplayName("托盘读码器10")]
        public TCPClientConfig TrayScanner10 { get; set; } = new TCPClientConfig();
        [Category("通信设置|分档后托盘读码器")]
        [DisplayName("托盘读码器11")]
        public TCPClientConfig TrayScanner11 { get; set; } = new TCPClientConfig();
        [Category("通信设置|分档后托盘读码器")]
        [DisplayName("托盘读码器12")]
        public TCPClientConfig TrayScanner12 { get; set; } = new TCPClientConfig();
        #endregion

        #region 电芯读码器方向(一把枪读2个电芯,安装方向不同时两个条码顺序可能相反,勾选=交换两个电芯顺序)
        [Category("通信设置|电芯读码器方向")]
        [DisplayName("分档前读码器1反向")]
        public bool PreCellScannerReverse1 { get; set; } = false;
        [Category("通信设置|电芯读码器方向")]
        [DisplayName("分档前读码器2反向")]
        public bool PreCellScannerReverse2 { get; set; } = false;
        [Category("通信设置|电芯读码器方向")]
        [DisplayName("分档前读码器3反向")]
        public bool PreCellScannerReverse3 { get; set; } = false;
        [Category("通信设置|电芯读码器方向")]
        [DisplayName("分档后读码器1反向")]
        public bool PostCellScannerReverse1 { get; set; } = false;
        [Category("通信设置|电芯读码器方向")]
        [DisplayName("分档后读码器2反向")]
        public bool PostCellScannerReverse2 { get; set; } = false;
        [Category("通信设置|电芯读码器方向")]
        [DisplayName("分档后读码器3反向")]
        public bool PostCellScannerReverse3 { get; set; } = false;
        [Category("通信设置|电芯读码器方向")]
        [DisplayName("分档后读码器4反向")]
        public bool PostCellScannerReverse4 { get; set; } = false;
        [Category("通信设置|电芯读码器方向")]
        [DisplayName("分档后读码器5反向")]
        public bool PostCellScannerReverse5 { get; set; } = false;
        [Category("通信设置|电芯读码器方向")]
        [DisplayName("分档后读码器6反向")]
        public bool PostCellScannerReverse6 { get; set; } = false;
        #endregion

        #region 基础设置
        [Role("基础设置")]
        [Category("基础设置|测试配置")]
        [DisplayName("设备工序")]
        public string Operation { get; set; } = "分档";
        [Category("基础设置|测试配置")]
        [DisplayName("托盘电芯数量(每个托盘的电芯格数)")]
        public int TrayCellCount { get; set; } = 12;
        [Category("基础设置|编号配置")]
        [DisplayName("设备编码")]
        public string EquipmentCode { get; set; }
        [Category("基础设置|位置配置")]
        [DisplayName("设备位置")]
        public string Location { get; set; }
        [Category("基础设置|测试配置")]
        [DisplayName("删除数据时间(单位:月,自动删除多少月之前的历史数据)")]
        public int DateLength { get; set; } = 3;

        /// <summary>分档档位映射：MES档位值 → PLC档位值（默认101-112一一对应）    //2026-11-16</summary>
        [Category("基础设置|分档配置")]
        [DisplayName("分档配置")]
        public List<GradeConfigItem> GradeConfigs { get; set; } = CreateDefaultGradeConfigs();

        private static List<GradeConfigItem> CreateDefaultGradeConfigs()
        {
            // 默认101-112一一对应，颜色沿用托盘原硬编码配色    //2026-11-16
            var defaultColors = new[]
            {
                "LightGreen", "Yellow", "Orange", "Tomato", "HotPink", "MediumPurple",
                "DeepSkyBlue", "Turquoise", "SpringGreen", "Gold", "SandyBrown", "Violet"
            };
            
            var list = new List<GradeConfigItem>();
            for (int i = 101; i <= 112; i++)
                list.Add(new GradeConfigItem
                {
                    MesGrade = i.ToString(),
                    PlcGrade = i.ToString(),
                    Color = defaultColors[i - 101]
                });
            return list;
        }
        #endregion

        #region 读码器配置数组访问(配置页不显示，供VM按索引连接)
        public TCPClientConfig[] GetPreCellScannerConfigs()
            => new[] { PreCellScanner1, PreCellScanner2, PreCellScanner3 };

        public TCPClientConfig[] GetPostCellScannerConfigs()
            => new[] { PostCellScanner1, PostCellScanner2, PostCellScanner3, PostCellScanner4, PostCellScanner5, PostCellScanner6 };

        public TCPClientConfig[] GetTrayScannerConfigs()
            => new[] { TrayScanner01, TrayScanner02, TrayScanner03, TrayScanner04, TrayScanner05, TrayScanner06,
                       TrayScanner07, TrayScanner08, TrayScanner09, TrayScanner10, TrayScanner11, TrayScanner12 };

        /// <summary>分档前3把电芯读码器方向(true=反向,两个电芯条码交换)</summary>
        public bool[] GetPreCellScannerReverse()
            => new[] { PreCellScannerReverse1, PreCellScannerReverse2, PreCellScannerReverse3 };

        /// <summary>分档后6把电芯读码器方向(true=反向,两个电芯条码交换)</summary>
        public bool[] GetPostCellScannerReverse()
            => new[] { PostCellScannerReverse1, PostCellScannerReverse2, PostCellScannerReverse3,
                       PostCellScannerReverse4, PostCellScannerReverse5, PostCellScannerReverse6 };
        #endregion
    }
}
