using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace JSH.Device
{
    public class ZD_queryAssembleInfo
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
        /// 托盘条码
        /// </summary>
        public string containerCode { get; set; }
        /// <summary>
        /// 库位号/设备号
        /// </summary>
        public string locationCode { get; set; }
    }
}
