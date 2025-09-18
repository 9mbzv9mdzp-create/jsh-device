using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace JSH.Device.Tools.Helper.Models
{
    public class ZD_Materials
    {
        /// <summary>
        /// SKU编码/电芯条码
        /// </summary>
        public string skuCode { get; set; }
        /// <summary>
        /// 品类编号
        /// </summary>
        public string skuCategory { get; set; }
        /// <summary>
        /// 物料名称/型号名称
        /// </summary>
        public string skuCategoryName { get; set; }
        /// <summary>
        /// 生产批次
        /// </summary>
        public string productLot { get; set; }
        /// <summary>
        /// 数量
        /// </summary>
        public string amount { get; set; }
        /// <summary>
        /// 单位
        /// </summary>
        public string unit { get; set; }
        /// <summary>
        /// 重量
        /// </summary>
        public string weight { get; set; }
        /// <summary>
        /// 通道号
        /// </summary>
        public int channel { get; set; }
        /// <summary>
        /// 质量等级
        /// </summary>
        public string battery_status { get; set; }
        /// <summary>
        /// 出口定义(分选/分档出口)
        /// </summary>
        public string battery_level { get; set; }
        /// <summary>
        /// 是否假电池
        /// </summary>
        public bool isFake { get; set; }
    }
}
