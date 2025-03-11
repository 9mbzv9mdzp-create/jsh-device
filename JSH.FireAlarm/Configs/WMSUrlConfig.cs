using System;
using System.Collections.Generic;
using System.ComponentModel;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace JSH.FireAlarm.Configs
{
    public class WMSUrlConfig
    { 
        [DisplayName("获取烟雾报警的库位")]
        public string GetSmokeAlarmSL { get; set; }

        [DisplayName("登录接口")]
        public string LoginURL { get; set; }
        [DisplayName("检查设备心跳接口地址")] 
        public string GetWmsSysTime { get; set; }
    }
    public class WCSUrlConfig
    {
       
        [DisplayName("检查连接")]
        public string CheckConnection { get; set; }
        [DisplayName("获取设备信息")]
        public string GetEquipments { get; set; }
    }
}
