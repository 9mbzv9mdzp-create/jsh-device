using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace JSH.Device
{
    public class ZD_applyToolsByDevice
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
        /// 库位号
        /// </summary>
        public string locationCode { get; set; }
        /// <summary>
        /// 工装类型
        /// </summary>
        public string toolType { get; set; }

    }
}
