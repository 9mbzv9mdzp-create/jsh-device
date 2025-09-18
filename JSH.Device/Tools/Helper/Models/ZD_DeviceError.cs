using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace JSH.Device.Tools.Helper.Models
{
    public class ZD_DeviceError
    {
        /// <summary>
        /// 系统编号
        /// </summary>
        public string systemCode { get; set; }
        /// <summary>
        /// 库编号
        /// </summary>
        public string houseCode { get; set; }

        /// <summary>
        /// 设备编号
        /// </summary>
        public string locationCode { get; set; }
        /// <summary>
        /// 设备状态  (0：设备正常 1：设备脱机 2：设备急停 3：设备报警)
        /// </summary>
        public string errorCode { get; set; }
        /// <summary>
        /// 默认0
        /// </summary>
        public string errorMessage { get; set; }
    }
}
