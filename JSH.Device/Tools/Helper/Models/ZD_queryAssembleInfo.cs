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

    public class trayCodeDto
    {
        public string trayCode { get; set; }
    }

    public class fmsGetCellListByTrayIdData
    {
        /// <summary>
        /// 托盘信息
        /// </summary>
        public trayStatus TrayStatus { get; set; }
        /// <summary>
        /// 电芯信息
        /// </summary>
        public List<batteryStatus> batteryStatus { get; set; }


    }

    public class trayStatus
    {
        /// <summary>
        /// 托盘条码
        /// </summary>
        public string trayCode { get; set; }
        /// <summary>
        /// 电芯状态
        /// </summary>
        public int status { get; set; }
        /// <summary>
        /// 操作代码
        /// </summary>
        public string operationCode { get; set; }
        /// <summary>
        /// 电芯路线
        /// </summary>
        public int route { get; set; }
        /// <summary>
        /// 记录
        /// </summary>
        public int markType { get; set; }

    }


    public class batteryStatus
    {
        /// <summary>
        /// 电芯条码
        /// </summary>
        public string batteryCode { get; set; }
        /// <summary>
        /// 电芯位置
        /// </summary>
        public int position { get; set; }
        /// <summary>
        /// 电芯状态
        /// </summary>
        public int status { get; set; }
        /// <summary>
        /// 电芯操作
        /// </summary>
        public string operationCode { get; set; }
        /// <summary>
        /// 电芯结果
        /// </summary>
        public int result { get; set; }
        /// <summary>
        /// 电芯路线
        /// </summary>
        public int route { get; set; }

    }

    public class Dependencydto
    {
        public string paramCode { get; set; }
        public int operation { get; set; }
        public string paramValue { get; set; }
    }
    public class DependencyListdto
    {
        public string batteryCode { get; set; }
        public List<Dependencydto> dependency { get; set; }
    }
}
