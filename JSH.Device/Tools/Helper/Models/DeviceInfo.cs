using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace JSH.Device.Tools.Helper.Models
{
 
    public class DeviceInfo
    {
        /// <summary>
        /// 与 wcsDeviceConfigDetail-Id 对应
        /// 与 sysAeraNode-sanDID对应
        /// </summary>
        public int Id { get; set; }

        public string Config { get; set; }
        /// <summary>
        /// 设备运行的状态，如果没有则为空
        /// </summary>
        public DeviceState State { get; set; }
    }


}
