using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace JSH.Device.Tools.Helper.Models
{
    public class ZD_noticeTakeOutByDevice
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
        public string deviceCode { get; set; }
        /// <summary>
        /// 移出库位类型 0正常出，1异常排
        /// </summary>
        public int moveType { get; set; }
        /// <summary>
        /// 托盘号
        /// </summary>
        public string containerCode { get; set; }
    }
}
