using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace JSH.Device.Tools.Helper.Models
{
    public class ZD_DeviceStatus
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
        /// 设备状态  ("0":设备停机 "1":设备运行 "2":设备脱机 "3" :设备报警)
        /// </summary>
        public string deviceStatus { get; set; }
        /// <summary>
       /// 默认0
        /// </summary>
        public string statusType { get; set; }

        public ZD_StatusBody parameters { get; set; }
    }
    public class ZD_StatusBody
    {
        /// <summary>
        /// 托盘编号
        /// </summary>
        public string containerCode { get; set; }
        /// <summary>
        /// 工序编号
        /// </summary>
        public string processCode { get; set; }
    }
}
