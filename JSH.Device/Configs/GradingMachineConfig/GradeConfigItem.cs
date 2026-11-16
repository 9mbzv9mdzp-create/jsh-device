using System.ComponentModel;

namespace JSH.Device.Configs.GradingMachineConfig
{
    /// <summary>
    /// 分档档位映射：MES返回的档位值 → 下发给PLC的档位值    //2026-11-16
    /// 两者格式不一定一致，默认 101-112 一一对应
    /// </summary>
    public class GradeConfigItem
    {
        /// <summary>MES分档值</summary>
        [DisplayName("MES分档值")]
        public string MesGrade { get; set; }

        /// <summary>PLC分档值</summary>
        [DisplayName("PLC分档值")]
        public string PlcGrade { get; set; }

        /// <summary>该档位在托盘上显示的颜色（颜色名如 Lime 或 #FF0000）    //2026-11-16</summary>
        [DisplayName("颜色")]
        public string Color { get; set; }
    }
}
