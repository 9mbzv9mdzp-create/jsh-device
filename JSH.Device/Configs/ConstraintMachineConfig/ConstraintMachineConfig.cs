using Communication.Configs;
using PropertyTools.DataAnnotations;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace JSH.Device.Configs.ConstraintMachineConfig
{
    public class ConstraintMachineConfig : ConfigBase
    {
        #region 通信设置
        [Role("通信设置")]
        [Category("通信设置|PLC")]
        [DisplayName("PLC通信配置")]
        public SiemensConfig PLCConfig { get; set; }

        [Category("通信设置|读码器")]
        [DisplayName("一层扫码枪")]
        public TCPClientConfig Tray1Scanner { get; set; }

        [Category("通信设置|读码器")]
        [DisplayName("二层扫码枪")]
        public TCPClientConfig Tray2Scanner { get; set; }

        [Category("通信设置|上层通信")]
        [DisplayName("离线模式")]
        public bool OfflineMode { get; set; } = true;
        #endregion

        #region 基础设置
        [Role("基础设置")]
        [Category("基础设置|测试配置")]
        [DisplayName("托盘通道总数")]
        public int ChannelCount { get; set; } = 32;

        [Category("基础设置|测试配置")]
        [DisplayName("设备工序")]
        public string Operation { get; set; } = "拘束";
        [Category("基础设置|编号配置")]
        [DisplayName("设备编码")]
        public string EquipmentCode { get; set; }
        [Category("基础设置|位置配置")]
        [DisplayName("设备位置")]
        public string Location { get; set; }
        [Category("基础设置|测试配置")]
        [DisplayName("删除数据时间(单位:月,自动删除多少月之前的历史数据)")]
        public int DateLength { get; set; } = 3;
        #endregion
    }
}
