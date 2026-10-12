using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

using SqlSugar;

namespace DataBase.Entity
{
    public class wcs_ocv_master
    {
        [SugarColumn(IsPrimaryKey = true, IsIdentity = true)]
        public int ID { get; set; }
        public int MasterType { get; set; }
        /// <summary>
        /// 每个通道对应的标准块
        /// </summary>
        public int ChannelNo { get; set; }
        /// <summary>
        /// 标准值，第三测量机构的校准值
        /// </summary>
        public float StandardValue { get; set; }
        /// <summary>
        /// 测量值，读取内阻表测量校准的值
        /// </summary>
        public float TestValue { get; set; }
        /// <summary>
        /// 允许误差
        /// <para>第一次测量计算：计算补偿值</para>
        /// <para>第二次测量计算： （标准值-测量值+补偿值） 大于 允许误差 ?  NG : OK   </para>
        /// </summary>
        public float ErrorSet { get; set; }
        /// <summary>
        /// 实际误差
        /// <para>第二次测量计算：标准值-测量值+补偿值 = 实际误差</para>
        /// </summary>
        public float AcutalError { get; set; }
        /// <summary>
        /// 测试结果
        /// <para>第二次计算：实际误差大于设定允许误差视为NG</para>
        /// </summary>
        public int TestReuslt { get; set; }
        public DateTime? TestTime { get; set; }
        /// <summary>
        /// 补偿值
        /// <para>第一次测量：标准值- 测量值 =补偿值 </para>
        /// </summary>
        public float OffSet { get; set; }
    }
    public class wcs_ocv_master_h
    {
        [SugarColumn(IsPrimaryKey = true, IsIdentity = true)]
        public int ID { get; set; }
        public int MasterType { get; set; }
        public int ChannelNo { get; set; }
        public float StandardValue { get; set; }
        public float TestValue { get; set; }
        public float ErrorSet { get; set; }
        public float AcutalError { get; set; }
        public float TestReuslt { get; set; }
        public DateTime? TestTime { get; set; }
        public float OffSet { get; set; }
        public DateTime InsertTime { get; set; }  = DateTime.Now;
    } 
}
