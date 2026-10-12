using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

using SqlSugar;

namespace DataBase.Entity
{
    public class wcs_autoocv_master
    {
        [SugarColumn(IsPrimaryKey = true, IsIdentity = true)]
        public int ID { get; set; }
        public int ChannelNo { get; set; }
        public float NormValue { get; set; }
        public float TestValue { get; set; }
        public float ErrorSet { get; set; }
        public float AllowErrorSet { get; set; }
        public string Result { get; set; }
        public DateTime TestTime { get; set; }
        public float OffSet { get; set; }
    }
    public class wcs_autoocv_master_h : wcs_autoocv_master
    {
    }
}
