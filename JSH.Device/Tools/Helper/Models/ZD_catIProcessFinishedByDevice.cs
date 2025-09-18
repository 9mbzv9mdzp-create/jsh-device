using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace JSH.Device
{
    public class ZD_catIProcessFinishedByDevice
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
        /// 工序编号
        /// </summary>
        public string processCode { get; set; }
        /// <summary>
        /// 库位号
        /// </summary>
        public string locationCode { get; set; }
        /// <summary>
        /// 资源号
        /// </summary>
        public string resource { get; set; }
        /// <summary>
        /// 
        /// </summary>
        public int resourceTier { get; set; }
        /// <summary>
        /// 托盘编号
        /// </summary>
        public string containerCode { get; set; }
    }
}
