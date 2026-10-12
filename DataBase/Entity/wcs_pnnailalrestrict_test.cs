using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

using SqlSugar;

namespace DataBase.Entity
{
    public class wcs_pnnailalrestrict_test
    {
        [SugarColumn(IsPrimaryKey = true, IsIdentity = true)]
        public int ID { get; set; }
        public int TrayType { get; set; }
        public string TrayCode { get; set; }
        public int ChannelNo { get; set; }
        public string BatteryCode { get; set; }
        public string Result { get; set; }
        public DateTime TestTime { get; set; }
    }
    public class wcs_pnnailalrestrict_test_h: wcs_pnnailalrestrict_test
    {

    }
}
