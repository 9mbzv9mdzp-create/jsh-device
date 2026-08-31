using JSH.Device.Controls;
using System;
using System.Collections.Generic;
using System.ComponentModel;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace JSH.Device.Caches
{
    /// <summary>
    /// 组盘机器人缓存
    /// </summary>
    public class PalletRobotCache:CacheBase
    {
        [DisplayName("组盘1 托盘条码")]
        public string TrayCode1 { get; set; }
        [DisplayName("组盘2 托盘条码")] 
        public string TrayCode2 { get; set; }

        [DisplayName("扫码枪位置电芯")]
        public string[] ScanBatteryCodes { get; set; }

        [DisplayName("抓取位电芯")]
        public string[] PregetBatteryCodes{ get; set; }

        [DisplayName("夹爪电芯")] 
        public string[] RobotClaws { get; set; }

    }

    
}
