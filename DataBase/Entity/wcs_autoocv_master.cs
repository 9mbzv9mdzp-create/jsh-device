using SqlSugar;
using System;
using System.Collections.Generic;
using System.ComponentModel;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace DataBase.Entity
{
    public class wcs_autoocv_master
    {
        [SugarColumn(IsPrimaryKey = true, IsIdentity = true)]
        public int ID { get; set; }
        [DisplayName("通道号")]
        public int ChannelNo { get; set; }
        [DisplayName("标准值")]
        public float NormValue { get; set; }
        [DisplayName("测试值")]
        public float TestValue { get; set; }
        [DisplayName("异常值")]
        public float ErrorSet { get; set; }
        [DisplayName("允许异常值")]
        public float AllowErrorSet { get; set; }
        [DisplayName("测试结果")]
        public string Result { get; set; }
        [DisplayName("测试时间")]
        public DateTime TestTime { get; set; }
        [DisplayName("补偿值")]
        public float OffSet { get; set; }
    }
    public class wcs_autoocv_master_h : wcs_autoocv_master
    {
    }
}
