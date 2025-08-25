using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using SqlSugar;

namespace JSH.Device.Tools.Helper.Models
{
    public class SysTrayStatusTable
    {


        /// <summary>
        /// 备  注:托盘编号
        /// 默认值:
        ///</summary> 
        public string TrayName { get; set; } = null;

        /// <summary>
        /// 备  注:通道数量
        /// 默认值:
        ///</summary> 
        public int? Channels { get; set; }
    }

    public class SysRealTimeTrayBattTable
    {

        /// <summary>
        /// 备  注:电芯条码
        /// 默认值:
        ///</summary>
        public string SFC { get; set; } = null;

        /// <summary>
        /// 备  注:托盘通道
        /// 默认值:
        ///</summary> 
        public int Channel { get; set; }
        /// <summary>
        /// 结果
        /// </summary>
        public string StatusCode { get; set; }

    }
    public class SysTrayBattTable
    {

        /// <summary>
        /// 备  注:电芯条码
        /// 默认值:
        ///</summary>
        public string SFC { get; set; } = null;

        /// <summary>
        /// 备  注:托盘通道
        /// 默认值:
        ///</summary> 
        public int Channel { get; set; }
        /// <summary>
        /// 结果
        /// </summary>
        public string Results { get; set; }

    }

    public class GetCellListByTrayIdData
    {
        /// <summary>
        /// 电芯条码
        /// </summary>
        public string SFC { get; set; }
        /// <summary>
        /// 通道
        /// </summary>
        public int Channel { get; set; }
    }
}
