using SqlSugar;
using System;

namespace DataBase.Entity
{
    /// <summary>
    /// 拘束机出盘测试数据表(需求 §6.3)
    /// 出盘时按单个电芯条码为粒度写入，一托盘出盘最多 32 条记录
    /// 工艺取值：夹拘束(一层) / 解拘束(二层)
    /// </summary>
    public class wcs_constraint_test
    {
        [SugarColumn(IsPrimaryKey = true, IsIdentity = true)]
        public int ID { get; set; }
        /// <summary>托盘条码(扫码枪)</summary>
        public string TrayCode { get; set; }
        /// <summary>电芯条码(通道绑定缓存)</summary>
        public string CellCode { get; set; }
        /// <summary>通道 1~32</summary>
        public int Channel { get; set; }
        /// <summary>工艺：夹拘束 / 解拘束</summary>
        public string Process { get; set; }
        /// <summary>测试时间(出盘时刻)</summary>
        public DateTime? TestTime { get; set; }
        /// <summary>拘束压力(PLC DBD10，仅夹拘束一层)</summary>
        public float? ConstraintPress { get; set; }
        /// <summary>拘束行程(PLC DBD14，仅夹拘束一层)</summary>
        public float? ConstraintStroke { get; set; }
        /// <summary>加压轴位置(PLC DBD18 一层 / DBD190 二层)</summary>
        public float? AxisPos { get; set; }
        /// <summary>加压轴压力(PLC DBD22 一层 / DBD194 二层)</summary>
        public float? AxisPress { get; set; }
    }
}
